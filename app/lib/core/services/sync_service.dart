import 'dart:async';

import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import '../database/app_database.dart';
import 'api_client.dart';

enum SyncConnectionState {
  unauthenticated,
  online,
  syncing,
  offline,
  error,
}

class SyncStatus {
  const SyncStatus({
    required this.state,
    required this.baseUrl,
    this.userEmail,
    this.userName,
    this.pendingCount = 0,
    this.lastSyncedAtUtc,
    this.lastError,
  });

  final SyncConnectionState state;
  final String baseUrl;
  final String? userEmail;
  final String? userName;
  final int pendingCount;
  final DateTime? lastSyncedAtUtc;
  final String? lastError;

  bool get isSignedIn => userEmail != null && userEmail!.isNotEmpty;

  SyncStatus copyWith({
    SyncConnectionState? state,
    String? baseUrl,
    String? Function()? userEmail,
    String? Function()? userName,
    int? pendingCount,
    DateTime? Function()? lastSyncedAtUtc,
    String? Function()? lastError,
  }) {
    return SyncStatus(
      state: state ?? this.state,
      baseUrl: baseUrl ?? this.baseUrl,
      userEmail: userEmail != null ? userEmail() : this.userEmail,
      userName: userName != null ? userName() : this.userName,
      pendingCount: pendingCount ?? this.pendingCount,
      lastSyncedAtUtc:
          lastSyncedAtUtc != null ? lastSyncedAtUtc() : this.lastSyncedAtUtc,
      lastError: lastError != null ? lastError() : this.lastError,
    );
  }
}

/// Online-first sync coordinator with SQLite offline backup.
///
/// - Listens to all Drift table mutations and pushes immediately when online.
/// - When offline or unreachable, mutations stay safely queued in `sync_outbox`
///   and local SQLite, then automatically flush on reconnect / retry / resume.
class SyncService {
  SyncService(this._db, {ApiClient? apiClient})
      : _api = apiClient ?? ApiClient();

  final AppDatabase _db;
  final ApiClient _api;

  final _statusController = StreamController<SyncStatus>.broadcast();
  SyncStatus _status = const SyncStatus(
    state: SyncConnectionState.unauthenticated,
    baseUrl: 'http://10.0.2.2:3000',
  );

  StreamSubscription<Set<TableUpdate>>? _tableUpdatesSub;
  StreamSubscription<int>? _outboxCountSub;
  Timer? _debounceTimer;
  Timer? _retryTimer;

  bool _isSyncing = false;
  bool _isApplyingServerChanges = false;
  bool _syncRequestedWhileBusy = false;

  SyncStatus get currentStatus => _status;
  Stream<SyncStatus> get statusStream => _statusController.stream;

  void _emit(SyncStatus next) {
    _status = next;
    if (!_statusController.isClosed) {
      _statusController.add(next);
    }
  }

  /// Initializes listeners and triggers an immediate online sync if signed in.
  Future<void> initialize() async {
    final meta = await _getMeta();
    final pending = await _countOutbox();

    _emit(
      SyncStatus(
        state: meta.accessToken != null
            ? SyncConnectionState.online
            : SyncConnectionState.unauthenticated,
        baseUrl: meta.baseUrl,
        userEmail: meta.userEmail,
        userName: meta.userName,
        pendingCount: pending,
        lastSyncedAtUtc: meta.lastSyncedAtUtc,
      ),
    );

    // Watch outbox count reactively
    _outboxCountSub?.cancel();
    _outboxCountSub = _db
        .selectOnly(_db.syncOutboxTable)
        .let((q) => q..addColumns([_db.syncOutboxTable.rowId.count()]))
        .map((r) => r.read(_db.syncOutboxTable.rowId.count()) ?? 0)
        .watchSingle()
        .listen((count) {
      _emit(_status.copyWith(pendingCount: count));
    });

    // Listen to local mutations across synced tables for immediate online-first push
    _tableUpdatesSub?.cancel();
    _tableUpdatesSub = _db.tableUpdates().listen((updates) {
      if (_isApplyingServerChanges) return;
      final touchedSyncedTable = updates.any(
        (u) => AppDatabase.syncedTableNames.contains(u.table),
      );
      if (!touchedSyncedTable) return;
      if (!_status.isSignedIn) return;
      scheduleOnlineSync();
    });

    // Periodic retry timer when offline or pending items exist
    _retryTimer?.cancel();
    _retryTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (_status.isSignedIn &&
          (_status.pendingCount > 0 ||
              _status.state == SyncConnectionState.offline)) {
        syncNow();
      }
    });

    if (_status.isSignedIn) {
      unawaited(syncNow());
    }
  }

  void scheduleOnlineSync({Duration delay = const Duration(milliseconds: 250)}) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, () {
      unawaited(syncNow());
    });
  }

  Future<bool> testConnection(String baseUrl) {
    return _api.checkHealth(baseUrl);
  }

  Future<void> updateBaseUrl(String baseUrl) async {
    final clean = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    await (_db.update(_db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .write(SyncMetaTableCompanion(baseUrl: Value(clean)));
    _emit(_status.copyWith(baseUrl: clean));
  }

  Future<void> register({
    required String baseUrl,
    required String email,
    required String password,
    String? name,
  }) async {
    await updateBaseUrl(baseUrl);
    final auth = await _api.register(
      baseUrl: _status.baseUrl,
      email: email,
      password: password,
      name: name,
    );
    await _saveAuthSession(auth);
    await _enqueueAllLocalRowsForInitialSync();
    await syncNow(forceFullPull: true);
  }

  Future<void> login({
    required String baseUrl,
    required String email,
    required String password,
  }) async {
    await updateBaseUrl(baseUrl);
    final auth = await _api.login(
      baseUrl: _status.baseUrl,
      email: email,
      password: password,
    );
    await _saveAuthSession(auth);
    await _enqueueAllLocalRowsForInitialSync();
    await syncNow(forceFullPull: true);
  }

  Future<void> logout() async {
    final meta = await _getMeta();
    if (meta.refreshToken != null) {
      await _api.logout(
        baseUrl: meta.baseUrl,
        refreshToken: meta.refreshToken!,
      );
    }
    await (_db.update(_db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .write(
      const SyncMetaTableCompanion(
        accessToken: Value(null),
        refreshToken: Value(null),
        userId: Value(null),
        userEmail: Value(null),
        userName: Value(null),
        lastPulledAtUtc: Value(null),
        lastSyncedAtUtc: Value(null),
      ),
    );
    _emit(
      SyncStatus(
        state: SyncConnectionState.unauthenticated,
        baseUrl: meta.baseUrl,
        pendingCount: _status.pendingCount,
      ),
    );
  }

  /// Runs a full online-first push + delta pull round-trip.
  /// If offline, leaves mutations in SQLite + `sync_outbox` without throwing.
  Future<bool> syncNow({bool forceFullPull = false}) async {
    final meta = await _getMeta();
    if (meta.accessToken == null || meta.refreshToken == null) {
      _emit(_status.copyWith(state: SyncConnectionState.unauthenticated));
      return false;
    }

    if (_isSyncing) {
      _syncRequestedWhileBusy = true;
      return false;
    }

    _isSyncing = true;
    _emit(
      _status.copyWith(
        state: SyncConnectionState.syncing,
        lastError: () => null,
      ),
    );

    try {
      // Snapshot current outbox entries so concurrent writes during the HTTP call
      // aren't cleared when this batch completes.
      final outboxRows = await _db.select(_db.syncOutboxTable).get();
      final pushPayload = outboxRows.isEmpty
          ? null
          : await _buildPushPayload(outboxRows);

      final response = await _syncWithAutoRefresh(
        meta: meta,
        sinceUtc: forceFullPull ? null : meta.lastPulledAtUtc,
        pushPayload: pushPayload,
      );

      // Apply server changes and clear pushed outbox rows in one transaction
      _isApplyingServerChanges = true;
      try {
        await _db.transaction(() async {
          await _setSuppressTriggers(true);
          try {
            await _applyServerChanges(response.changes);
          } finally {
            await _setSuppressTriggers(false);
          }

          // Clear only the exact outbox rows we pushed (if not re-enqueued later)
          for (final item in outboxRows) {
            await (_db.delete(_db.syncOutboxTable)
                  ..where(
                    (t) =>
                        t.tableNameCol.equals(item.tableNameCol) &
                        t.rowId.equals(item.rowId) &
                        t.enqueuedAtUtc
                            .isSmallerOrEqualValue(item.enqueuedAtUtc),
                  ))
                .go();
          }

          final now = DateTime.now().toUtc();
          await (_db.update(_db.syncMetaTable)
                ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
              .write(
            SyncMetaTableCompanion(
              lastPulledAtUtc: Value(response.serverTime),
              lastSyncedAtUtc: Value(now),
            ),
          );
        });
      } finally {
        _isApplyingServerChanges = false;
      }

      final remaining = await _countOutbox();
      _emit(
        _status.copyWith(
          state: SyncConnectionState.online,
          pendingCount: remaining,
          lastSyncedAtUtc: () => DateTime.now().toUtc(),
          lastError: () => null,
        ),
      );
      return true;
    } on ApiException catch (e) {
      if (e.isNetworkError) {
        _emit(
          _status.copyWith(
            state: SyncConnectionState.offline,
            lastError: () => 'Offline - changes saved locally as backup',
          ),
        );
      } else if (e.statusCode == 401) {
        _emit(
          _status.copyWith(
            state: SyncConnectionState.error,
            lastError: () => 'Session expired. Please sign in again.',
          ),
        );
      } else {
        _emit(
          _status.copyWith(
            state: SyncConnectionState.error,
            lastError: () => e.message,
          ),
        );
      }
      return false;
    } catch (e) {
      _emit(
        _status.copyWith(
          state: SyncConnectionState.error,
          lastError: () => e.toString(),
        ),
      );
      return false;
    } finally {
      _isSyncing = false;
      if (_syncRequestedWhileBusy) {
        _syncRequestedWhileBusy = false;
        scheduleOnlineSync(delay: const Duration(milliseconds: 150));
      }
    }
  }

  Future<SyncApiResponse> _syncWithAutoRefresh({
    required SyncMetaTableData meta,
    required DateTime? sinceUtc,
    required Map<String, dynamic>? pushPayload,
  }) async {
    try {
      return await _api.sync(
        baseUrl: meta.baseUrl,
        accessToken: meta.accessToken!,
        sinceUtc: sinceUtc,
        pushPayload: pushPayload,
      );
    } on ApiException catch (e) {
      if (e.statusCode != 401 || meta.refreshToken == null) rethrow;

      // Refresh access + refresh token pair and retry once
      final refreshed = await _api.refreshTokens(
        baseUrl: meta.baseUrl,
        refreshToken: meta.refreshToken!,
      );
      await (_db.update(_db.syncMetaTable)
            ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
          .write(
        SyncMetaTableCompanion(
          accessToken: Value(refreshed.accessToken),
          refreshToken: Value(refreshed.refreshToken),
        ),
      );
      return _api.sync(
        baseUrl: meta.baseUrl,
        accessToken: refreshed.accessToken,
        sinceUtc: sinceUtc,
        pushPayload: pushPayload,
      );
    }
  }

  Future<void> _saveAuthSession(AuthResponse auth) async {
    await (_db.update(_db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .write(
      SyncMetaTableCompanion(
        accessToken: Value(auth.accessToken),
        refreshToken: Value(auth.refreshToken),
        userId: Value(auth.userId),
        userEmail: Value(auth.email),
        userName: Value(auth.name),
        lastPulledAtUtc: const Value(null),
      ),
    );
    _emit(
      _status.copyWith(
        state: SyncConnectionState.online,
        userEmail: () => auth.email,
        userName: () => auth.name,
        lastError: () => null,
      ),
    );
  }

  Future<void> _enqueueAllLocalRowsForInitialSync() async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      for (final table in AppDatabase.syncedTableNames) {
        final rows = await _db.customSelect('SELECT id FROM $table').get();
        for (final row in rows) {
          final id = row.read<String>('id');
          await _db.into(_db.syncOutboxTable).insertOnConflictUpdate(
                SyncOutboxTableCompanion.insert(
                  tableNameCol: table,
                  rowId: id,
                  enqueuedAtUtc: now,
                ),
              );
        }
      }
    });
  }

  Future<Map<String, dynamic>> _buildPushPayload(
    List<SyncOutboxTableData> outboxRows,
  ) async {
    final byTable = <String, Set<String>>{};
    for (final row in outboxRows) {
      byTable.putIfAbsent(row.tableNameCol, () => <String>{}).add(row.rowId);
    }

    Future<List<Map<String, dynamic>>> fetchJson<T extends Table, D>(
      TableInfo<T, D> table,
      String sqlName,
      Map<String, dynamic> Function(D) toJson,
    ) async {
      final ids = byTable[sqlName];
      if (ids == null || ids.isEmpty) return const [];
      final rows = await (_db.select(table)
            ..where((t) => (t as dynamic).id.isIn(ids.toList())))
          .get();
      return rows.map((r) => toJson(r)).toList();
    }

    Map<String, dynamic>? appSettingsJson;
    if (byTable.containsKey('app_settings')) {
      final s = await (_db.select(_db.appSettingsTable)
            ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
          .getSingleOrNull();
      if (s != null) {
        appSettingsJson = {
          'id': s.id,
          'onboardingCompleted': s.onboardingCompleted,
          'themeMode': s.themeMode,
          'dateFormat': s.dateFormat,
          'numberFormat': s.numberFormat,
          'weekStartDay': s.weekStartDay,
          'lastUsedAccountId': s.lastUsedAccountId,
          'createdAt': s.createdAt.toUtc().toIso8601String(),
          'updatedAt': s.updatedAt.toUtc().toIso8601String(),
          'deletedAt': s.deletedAt?.toUtc().toIso8601String(),
        };
      }
    }

    return {
      'accounts': await fetchJson(_db.accounts, 'accounts', (e) => e.toJson()),
      'categories':
          await fetchJson(_db.categories, 'categories', (e) => e.toJson()),
      'transportMethods': await fetchJson(
        _db.transportMethods,
        'transport_methods',
        (e) => e.toJson(),
      ),
      'transportLocations': await fetchJson(
        _db.transportLocations,
        'transport_locations',
        (e) => e.toJson(),
      ),
      'people': await fetchJson(_db.people, 'people', (e) => e.toJson()),
      'transactions':
          await fetchJson(_db.transactions, 'transactions', (e) => e.toJson()),
      'debtEntries':
          await fetchJson(_db.debtEntries, 'debt_entries', (e) => e.toJson()),
      'subscriptions': await fetchJson(
        _db.subscriptions,
        'subscriptions',
        (e) => e.toJson(),
      ),
      'subscriptionMembers': await fetchJson(
        _db.subscriptionMembers,
        'subscription_members',
        (e) => e.toJson(),
      ),
      'subscriptionPriceHistory': await fetchJson(
        _db.subscriptionPriceHistory,
        'subscription_price_history',
        (e) => e.toJson(),
      ),
      'subscriptionCycles': await fetchJson(
        _db.subscriptionCycles,
        'subscription_cycles',
        (e) => e.toJson(),
      ),
      'subscriptionCycleMembers': await fetchJson(
        _db.subscriptionCycleMembers,
        'subscription_cycle_members',
        (e) => e.toJson(),
      ),
      if (appSettingsJson != null) 'appSettings': appSettingsJson,
    };
  }

  Future<void> _applyServerChanges(Map<String, dynamic> changes) async {
    Future<void> mergeList<T extends Table, D extends Insertable<D>>(
      TableInfo<T, D> table,
      String key,
      D Function(Map<String, dynamic>) fromJson,
    ) async {
      final rawList = changes[key];
      if (rawList is! List || rawList.isEmpty) return;

      for (final item in rawList) {
        if (item is! Map<String, dynamic>) continue;
        final normalized = _normalizeServerRowForDrift(item);
        final id = normalized['id'] as String?;
        final incomingUpdatedMs = normalized['updatedAt'] as int?;
        if (id == null || incomingUpdatedMs == null) continue;

        final existing = await _db.customSelect(
          'SELECT updated_at FROM ${table.actualTableName} WHERE id = ?',
          variables: [Variable.withString(id)],
        ).getSingleOrNull();

        if (existing != null) {
          final localUpdated = existing.read<DateTime>('updated_at');
          if (localUpdated.toUtc().millisecondsSinceEpoch > incomingUpdatedMs) {
            continue; // Local version is newer
          }
        }

        final entity = fromJson(normalized);
        await _db.into(table).insertOnConflictUpdate(entity);
      }
    }

    // Apply in foreign-key dependency order
    await mergeList(_db.accounts, 'accounts', Account.fromJson);
    await mergeList(_db.categories, 'categories', Category.fromJson);
    await mergeList(
      _db.transportMethods,
      'transportMethods',
      TransportMethod.fromJson,
    );
    await mergeList(
      _db.transportLocations,
      'transportLocations',
      TransportLocation.fromJson,
    );
    await mergeList(_db.people, 'people', Person.fromJson);
    await mergeList(_db.transactions, 'transactions', Transaction.fromJson);
    await mergeList(
      _db.debtEntries,
      'debtEntries',
      (json) => DebtEntry.fromJson({'affectsBalance': true, ...json}),
    );
    await mergeList(_db.subscriptions, 'subscriptions', Subscription.fromJson);
    await mergeList(
      _db.subscriptionMembers,
      'subscriptionMembers',
      SubscriptionMember.fromJson,
    );
    await mergeList(
      _db.subscriptionPriceHistory,
      'subscriptionPriceHistory',
      SubscriptionPriceHistoryData.fromJson,
    );
    await mergeList(
      _db.subscriptionCycles,
      'subscriptionCycles',
      SubscriptionCycle.fromJson,
    );
    await mergeList(
      _db.subscriptionCycleMembers,
      'subscriptionCycleMembers',
      SubscriptionCycleMember.fromJson,
    );

    // Merge AppSettings while preserving device-local appLockEnabled / pinHash
    final rawSettings = changes['appSettings'];
    if (rawSettings is Map<String, dynamic>) {
      final normalized = _normalizeServerRowForDrift(rawSettings);
      final incomingUpdatedMs = normalized['updatedAt'] as int?;
      final existing = await (_db.select(_db.appSettingsTable)
            ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
          .getSingleOrNull();

      if (incomingUpdatedMs != null &&
          (existing == null ||
              existing.updatedAt.toUtc().millisecondsSinceEpoch <=
                  incomingUpdatedMs)) {
        await (_db.update(_db.appSettingsTable)
              ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
            .write(
          AppSettingsTableCompanion(
            onboardingCompleted:
                Value(normalized['onboardingCompleted'] as bool? ?? false),
            themeMode: Value(normalized['themeMode'] as String? ?? 'dark'),
            dateFormat:
                Value(normalized['dateFormat'] as String? ?? 'dd MMM yyyy'),
            numberFormat: Value(normalized['numberFormat'] as String? ?? 'en_IN'),
            weekStartDay: Value((normalized['weekStartDay'] as num?)?.toInt() ?? 6),
            lastUsedAccountId:
                Value(normalized['lastUsedAccountId'] as String?),
            updatedAt: Value(
              DateTime.fromMillisecondsSinceEpoch(
                incomingUpdatedMs,
                isUtc: true,
              ),
            ),
          ),
        );
      }
    }
  }

  static const _dateKeys = {
    'createdAt',
    'updatedAt',
    'deletedAt',
    'dateTimeUtc',
    'dueDateUtc',
    'endDateUtc',
    'providerPaidAtUtc',
    'paidAtUtc',
  };

  Map<String, dynamic> _normalizeServerRowForDrift(Map<String, dynamic> row) {
    final out = <String, dynamic>{};
    for (final entry in row.entries) {
      final key = entry.key;
      final val = entry.value;
      if (_dateKeys.contains(key)) {
        if (val is String && val.isNotEmpty) {
          out[key] = DateTime.parse(val).toUtc().millisecondsSinceEpoch;
        } else if (val is int) {
          out[key] = val;
        } else {
          out[key] = null;
        }
      } else {
        out[key] = val;
      }
    }
    return out;
  }

  Future<void> _setSuppressTriggers(bool suppress) async {
    await (_db.update(_db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .write(SyncMetaTableCompanion(suppressTriggers: Value(suppress ? 1 : 0)));
  }

  Future<SyncMetaTableData> _getMeta() async {
    final row = await (_db.select(_db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .getSingleOrNull();
    if (row != null) return row;
    await _db.into(_db.syncMetaTable).insert(
          SyncMetaTableCompanion.insert(id: AppConstants.defaultSettingsId),
          mode: InsertMode.insertOrIgnore,
        );
    return (_db.select(_db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .getSingle();
  }

  Future<int> _countOutbox() async {
    final row = await _db
        .customSelect('SELECT COUNT(*) AS c FROM sync_outbox')
        .getSingle();
    return row.read<int>('c');
  }

  void dispose() {
    _debounceTimer?.cancel();
    _retryTimer?.cancel();
    _tableUpdatesSub?.cancel();
    _outboxCountSub?.cancel();
    _api.dispose();
    _statusController.close();
  }
}

extension _LetExt<T> on T {
  R let<R>(R Function(T) block) => block(this);
}
