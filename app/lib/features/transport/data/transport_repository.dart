import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/id_generator.dart';
import '../../accounts/domain/account_models.dart';
import '../domain/transport_models.dart';

class TransportRepository {
  TransportRepository(this._db);

  final AppDatabase _db;

  Stream<List<TransportMethod>> watchMethods({bool includeArchived = false}) {
    final q = _db.select(_db.transportMethods)
      ..where((t) {
        Expression<bool> cond = t.deletedAt.isNull();
        if (!includeArchived) cond = cond & t.isArchived.equals(false);
        return cond;
      })
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.name),
      ]);
    return q.watch();
  }

  Stream<List<TransportLocation>> watchLocations({bool includeArchived = false}) {
    final q = _db.select(_db.transportLocations)
      ..where((t) {
        Expression<bool> cond = t.deletedAt.isNull();
        if (!includeArchived) cond = cond & t.isArchived.equals(false);
        return cond;
      })
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.name),
      ]);
    return q.watch();
  }

  Future<String> createMethod({
    required String name,
    String icon = 'directions_bus',
  }) async {
    final now = DateTime.now().toUtc();
    final id = generateId();
    final count = await _db.transportMethods.count().getSingle();
    await _db.into(_db.transportMethods).insert(
          TransportMethodsCompanion.insert(
            id: id,
            name: name.trim(),
            icon: Value(icon),
            sortOrder: Value(count),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updateMethod({
    required String id,
    String? name,
    String? icon,
    bool? isArchived,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.transportMethods)..where((t) => t.id.equals(id)))
        .write(
      TransportMethodsCompanion(
        name: name != null ? Value(name.trim()) : const Value.absent(),
        icon: icon != null ? Value(icon) : const Value.absent(),
        isArchived:
            isArchived != null ? Value(isArchived) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  Future<SafeDeleteResult> safeDeleteMethod(String id) async {
    return _db.transaction(() async {
      final used = await (_db.selectOnly(_db.transactions)
            ..addColumns([_db.transactions.id.count()])
            ..where(
              _db.transactions.deletedAt.isNull() &
                  _db.transactions.transportMethodId.equals(id),
            ))
          .map((r) => r.read(_db.transactions.id.count()) ?? 0)
          .getSingle();

      final now = DateTime.now().toUtc();
      if (used > 0) {
        await (_db.update(_db.transportMethods)..where((t) => t.id.equals(id)))
            .write(
          TransportMethodsCompanion(
            isArchived: const Value(true),
            updatedAt: Value(now),
          ),
        );
        return SafeDeleteResult.archived;
      }
      await (_db.update(_db.transportMethods)..where((t) => t.id.equals(id)))
          .write(
        TransportMethodsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      return SafeDeleteResult.deleted;
    });
  }

  Future<void> restoreMethod(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.transportMethods)..where((t) => t.id.equals(id)))
        .write(
      TransportMethodsCompanion(
        deletedAt: const Value(null),
        isArchived: const Value(false),
        updatedAt: Value(now),
      ),
    );
  }

  Future<String> createLocation(String name) async {
    final trimmed = name.trim();
    final existing = await (_db.select(_db.transportLocations)
          ..where((t) => t.deletedAt.isNull()))
        .get();
    for (final loc in existing) {
      if (loc.name.toLowerCase() == trimmed.toLowerCase()) {
        if (loc.isArchived) {
          await updateLocation(id: loc.id, isArchived: false);
        }
        return loc.id;
      }
    }
    final now = DateTime.now().toUtc();
    final id = generateId();
    await _db.into(_db.transportLocations).insert(
          TransportLocationsCompanion.insert(
            id: id,
            name: trimmed,
            sortOrder: Value(existing.length),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updateLocation({
    required String id,
    String? name,
    bool? isArchived,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.transportLocations)..where((t) => t.id.equals(id)))
        .write(
      TransportLocationsCompanion(
        name: name != null ? Value(name.trim()) : const Value.absent(),
        isArchived:
            isArchived != null ? Value(isArchived) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  Future<SafeDeleteResult> safeDeleteLocation(String id) async {
    return _db.transaction(() async {
      final used = await (_db.selectOnly(_db.transactions)
            ..addColumns([_db.transactions.id.count()])
            ..where(
              _db.transactions.deletedAt.isNull() &
                  (_db.transactions.transportFromLocationId.equals(id) |
                      _db.transactions.transportToLocationId.equals(id)),
            ))
          .map((r) => r.read(_db.transactions.id.count()) ?? 0)
          .getSingle();

      final now = DateTime.now().toUtc();
      if (used > 0) {
        await (_db.update(_db.transportLocations)
              ..where((t) => t.id.equals(id)))
            .write(
          TransportLocationsCompanion(
            isArchived: const Value(true),
            updatedAt: Value(now),
          ),
        );
        return SafeDeleteResult.archived;
      }
      await (_db.update(_db.transportLocations)..where((t) => t.id.equals(id)))
          .write(
        TransportLocationsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      return SafeDeleteResult.deleted;
    });
  }

  Future<void> restoreLocation(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.transportLocations)..where((t) => t.id.equals(id)))
        .write(
      TransportLocationsCompanion(
        deletedAt: const Value(null),
        isArchived: const Value(false),
        updatedAt: Value(now),
      ),
    );
  }

  /// Suggests recent/frequent routes as one-tap chips in the quick-add sheet.
  Stream<List<FrequentRoute>> watchFrequentRoutes({int limit = 6}) {
    final q = _db.customSelect(
      '''
      SELECT
        t.transport_from_location_id AS from_id,
        fl.name AS from_name,
        t.transport_to_location_id AS to_id,
        tl.name AS to_name,
        t.transport_method_id AS method_id,
        m.name AS method_name,
        COUNT(*) AS trip_count,
        CAST(SUM(t.amount_paisa) / COUNT(*) AS INTEGER) AS avg_amount_paisa,
        MAX(t.date_time_utc) AS last_used
      FROM transactions t
      INNER JOIN transport_locations fl ON fl.id = t.transport_from_location_id
      INNER JOIN transport_locations tl ON tl.id = t.transport_to_location_id
      LEFT JOIN transport_methods m ON m.id = t.transport_method_id
      WHERE t.deleted_at IS NULL
        AND t.transport_from_location_id IS NOT NULL
        AND t.transport_to_location_id IS NOT NULL
      GROUP BY
        t.transport_from_location_id,
        t.transport_to_location_id,
        t.transport_method_id
      ORDER BY trip_count DESC, last_used DESC
      LIMIT ?
      ''',
      variables: [Variable.withInt(limit)],
      readsFrom: {
        _db.transactions,
        _db.transportLocations,
        _db.transportMethods,
      },
    );

    return q.watch().map((rows) {
      return rows
          .map(
            (r) => FrequentRoute(
              fromLocationId: r.read<String>('from_id'),
              fromName: r.read<String>('from_name'),
              toLocationId: r.read<String>('to_id'),
              toName: r.read<String>('to_name'),
              methodId: r.readNullable<String>('method_id'),
              methodName: r.readNullable<String>('method_name'),
              tripCount: r.read<int>('trip_count'),
              avgAmountPaisa: r.read<int>('avg_amount_paisa'),
            ),
          )
          .toList();
    });
  }
}
