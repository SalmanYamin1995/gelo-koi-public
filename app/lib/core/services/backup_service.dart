import 'dart:convert';
import 'dart:io';

import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/app_database.dart';
import '../utils/money_formatter.dart';

class ImportSummary {
  const ImportSummary({
    required this.insertedCount,
    required this.skippedCount,
  });

  final int insertedCount;
  final int skippedCount;
}

/// Handles full JSON backup/restore (idempotent, deduplicated by UUID)
/// and CSV export of transactions.
class BackupService {
  BackupService(this._db);

  final AppDatabase _db;

  static const int backupFormatVersion = 1;

  Future<String> exportFullJsonString() async {
    final data = <String, dynamic>{
      'formatVersion': backupFormatVersion,
      'exportedAtUtc': DateTime.now().toUtc().toIso8601String(),
      'accounts':
          (await _db.select(_db.accounts).get()).map((e) => e.toJson()).toList(),
      'categories': (await _db.select(_db.categories).get())
          .map((e) => e.toJson())
          .toList(),
      'transportMethods': (await _db.select(_db.transportMethods).get())
          .map((e) => e.toJson())
          .toList(),
      'transportLocations': (await _db.select(_db.transportLocations).get())
          .map((e) => e.toJson())
          .toList(),
      'people':
          (await _db.select(_db.people).get()).map((e) => e.toJson()).toList(),
      'transactions': (await _db.select(_db.transactions).get())
          .map((e) => e.toJson())
          .toList(),
      'debtEntries': (await _db.select(_db.debtEntries).get())
          .map((e) => e.toJson())
          .toList(),
      'subscriptions': (await _db.select(_db.subscriptions).get())
          .map((e) => e.toJson())
          .toList(),
      'subscriptionMembers': (await _db.select(_db.subscriptionMembers).get())
          .map((e) => e.toJson())
          .toList(),
      'subscriptionPriceHistory':
          (await _db.select(_db.subscriptionPriceHistory).get())
              .map((e) => e.toJson())
              .toList(),
      'subscriptionCycles': (await _db.select(_db.subscriptionCycles).get())
          .map((e) => e.toJson())
          .toList(),
      'subscriptionCycleMembers':
          (await _db.select(_db.subscriptionCycleMembers).get())
              .map((e) => e.toJson())
              .toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  Future<File> writeBackupJsonFile() async {
    final dir = await getTemporaryDirectory();
    final ts = DateTime.now().toIso8601String().replaceAll(':', '-');
    final file = File(p.join(dir.path, 'gelo_koi_backup_$ts.json'));
    final jsonStr = await exportFullJsonString();
    return file.writeAsString(jsonStr);
  }

  /// Validates and imports a full JSON backup inside a single DB transaction.
  /// Existing records with matching UUIDs are skipped (no duplication).
  Future<ImportSummary> importFullJsonString(String rawJson) async {
    final dynamic decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid backup JSON root object');
    }
    final version = decoded['formatVersion'];
    if (version is! int || version > backupFormatVersion) {
      throw FormatException('Unsupported backup format version: $version');
    }

    var inserted = 0;
    var skipped = 0;

    await _db.transaction(() async {
      Future<void> importList<T extends Table, D extends Insertable<D>>(
        TableInfo<T, D> table,
        String key,
        D Function(Map<String, dynamic>) fromJson,
      ) async {
        final rawList = decoded[key];
        if (rawList is! List) return;
        final existingRows = await _db
            .customSelect('SELECT id FROM ${table.actualTableName}')
            .get();
        final existingIds = {
          for (final r in existingRows) r.read<String>('id'),
        };
        for (final item in rawList) {
          if (item is! Map<String, dynamic>) continue;
          final id = item['id'];
          if (id is! String || existingIds.contains(id)) {
            skipped++;
            continue;
          }
          final entity = fromJson(item);
          await _db
              .into(table)
              .insert(entity, mode: InsertMode.insertOrIgnore);
          existingIds.add(id);
          inserted++;
        }
      }

      // Order respects foreign key dependencies
      await importList(_db.accounts, 'accounts', Account.fromJson);
      await importList(_db.categories, 'categories', Category.fromJson);
      await importList(
        _db.transportMethods,
        'transportMethods',
        TransportMethod.fromJson,
      );
      await importList(
        _db.transportLocations,
        'transportLocations',
        TransportLocation.fromJson,
      );
      await importList(_db.people, 'people', Person.fromJson);
      await importList(_db.transactions, 'transactions', Transaction.fromJson);
      await importList(
        _db.debtEntries,
        'debtEntries',
        (json) => DebtEntry.fromJson({
          'affectsBalance': true,
          ...json,
        }),
      );
      await importList(
        _db.subscriptions,
        'subscriptions',
        Subscription.fromJson,
      );
      await importList(
        _db.subscriptionMembers,
        'subscriptionMembers',
        SubscriptionMember.fromJson,
      );
      await importList(
        _db.subscriptionPriceHistory,
        'subscriptionPriceHistory',
        SubscriptionPriceHistoryData.fromJson,
      );
      await importList(
        _db.subscriptionCycles,
        'subscriptionCycles',
        SubscriptionCycle.fromJson,
      );
      await importList(
        _db.subscriptionCycleMembers,
        'subscriptionCycleMembers',
        SubscriptionCycleMember.fromJson,
      );
    });

    return ImportSummary(insertedCount: inserted, skippedCount: skipped);
  }

  Future<File> writeTransactionsCsvFile() async {
    final txs = await (_db.select(_db.transactions)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.dateTimeUtc)]))
        .get();
    final accounts = {
      for (final a in await _db.select(_db.accounts).get()) a.id: a.name,
    };
    final categories = {
      for (final c in await _db.select(_db.categories).get()) c.id: c.name,
    };
    final locations = {
      for (final l in await _db.select(_db.transportLocations).get())
        l.id: l.name,
    };
    final methods = {
      for (final m in await _db.select(_db.transportMethods).get())
        m.id: m.name,
    };

    final rows = <List<dynamic>>[
      [
        'Date (Local)',
        'Type',
        'Amount (BDT)',
        'Fee (BDT)',
        'Account',
        'To Account',
        'Category',
        'Description',
        'From',
        'To',
        'Transport Method',
      ],
      for (final tx in txs)
        [
          tx.dateTimeUtc.toLocal().toIso8601String(),
          tx.type.toUpperCase(),
          MoneyFormatter.toInputString(tx.amountPaisa),
          tx.feePaisa > 0 ? MoneyFormatter.toInputString(tx.feePaisa) : '',
          accounts[tx.accountId] ?? '',
          tx.toAccountId != null ? (accounts[tx.toAccountId!] ?? '') : '',
          tx.categoryId != null ? (categories[tx.categoryId!] ?? '') : '',
          tx.description,
          tx.transportFromLocationId != null
              ? (locations[tx.transportFromLocationId!] ?? '')
              : '',
          tx.transportToLocationId != null
              ? (locations[tx.transportToLocationId!] ?? '')
              : '',
          tx.transportMethodId != null
              ? (methods[tx.transportMethodId!] ?? '')
              : '',
        ],
    ];

    final csvData = const ListToCsvConverter().convert(rows);
    final dir = await getTemporaryDirectory();
    final ts = DateTime.now().toIso8601String().replaceAll(':', '-');
    final file = File(p.join(dir.path, 'gelo_koi_transactions_$ts.csv'));
    return file.writeAsString(csvData);
  }
}
