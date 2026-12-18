import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

typedef Person = PeopleData;

@DriftDatabase(
  tables: [
    Accounts,
    Categories,
    TransportMethods,
    TransportLocations,
    Transactions,
    People,
    DebtEntries,
    Subscriptions,
    SubscriptionMembers,
    SubscriptionPriceHistory,
    SubscriptionCycles,
    SubscriptionCycleMembers,
    AppSettingsTable,
    SyncMetaTable,
    SyncOutboxTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 4;

  static const List<String> syncedTableNames = [
    'accounts',
    'categories',
    'transport_methods',
    'transport_locations',
    'people',
    'transactions',
    'debt_entries',
    'subscriptions',
    'subscription_members',
    'subscription_price_history',
    'subscription_cycles',
    'subscription_cycle_members',
    'app_settings',
  ];

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _createIndexes();
          await _ensureSyncMetaRow();
          await _createSyncTriggers();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await customStatement(
              "UPDATE app_settings SET theme_mode = 'dark' WHERE theme_mode = 'system'",
            );
          }
          if (from < 3) {
            await m.addColumn(debtEntries, debtEntries.affectsBalance);
          }
          if (from < 4) {
            await m.createTable(syncMetaTable);
            await m.createTable(syncOutboxTable);
          }
          await _createIndexes();
          await _ensureSyncMetaRow();
          await _createSyncTriggers();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          if (details.wasCreated) {
            await _createIndexes();
          }
          await _ensureSyncMetaRow();
          await _createSyncTriggers();
        },
      );

  Future<void> _ensureSyncMetaRow() async {
    await customStatement(
      "INSERT OR IGNORE INTO sync_meta (id, base_url, suppress_triggers) VALUES ('default', 'http://10.0.2.2:3000', 0)",
    );
  }

  Future<void> _createSyncTriggers() async {
    for (final table in syncedTableNames) {
      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_sync_${table}_insert
        AFTER INSERT ON $table
        WHEN (SELECT COALESCE(MAX(suppress_triggers), 0) FROM sync_meta WHERE id = 'default') = 0
        BEGIN
          INSERT OR REPLACE INTO sync_outbox (table_name, row_id, enqueued_at_utc)
          VALUES ('$table', NEW.id, CAST(strftime('%s', 'now') AS INTEGER));
        END;
      ''');
      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_sync_${table}_update
        AFTER UPDATE ON $table
        WHEN (SELECT COALESCE(MAX(suppress_triggers), 0) FROM sync_meta WHERE id = 'default') = 0
        BEGIN
          INSERT OR REPLACE INTO sync_outbox (table_name, row_id, enqueued_at_utc)
          VALUES ('$table', NEW.id, CAST(strftime('%s', 'now') AS INTEGER));
        END;
      ''');
    }
  }

  Future<void> _createIndexes() async {
    const statements = [
      'CREATE INDEX IF NOT EXISTS idx_tx_active_date ON transactions (deleted_at, date_time_utc DESC)',
      'CREATE INDEX IF NOT EXISTS idx_tx_account_date ON transactions (deleted_at, account_id, date_time_utc DESC)',
      'CREATE INDEX IF NOT EXISTS idx_tx_to_account ON transactions (deleted_at, to_account_id)',
      'CREATE INDEX IF NOT EXISTS idx_tx_category_date ON transactions (deleted_at, category_id, date_time_utc DESC)',
      'CREATE INDEX IF NOT EXISTS idx_tx_type_date ON transactions (deleted_at, type, date_time_utc DESC)',
      'CREATE INDEX IF NOT EXISTS idx_tx_transport ON transactions (deleted_at, transport_method_id, transport_from_location_id, transport_to_location_id)',
      'CREATE INDEX IF NOT EXISTS idx_tx_related ON transactions (related_transaction_id)',
      'CREATE INDEX IF NOT EXISTS idx_debt_person_date ON debt_entries (deleted_at, person_id, date_time_utc DESC)',
      'CREATE INDEX IF NOT EXISTS idx_debt_account ON debt_entries (deleted_at, account_id)',
      'CREATE INDEX IF NOT EXISTS idx_debt_due ON debt_entries (deleted_at, due_date_utc)',
      'CREATE INDEX IF NOT EXISTS idx_sub_cycles_sub_ym ON subscription_cycles (subscription_id, cycle_year, cycle_month)',
      'CREATE INDEX IF NOT EXISTS idx_sub_cycles_due ON subscription_cycles (deleted_at, due_date_utc)',
      'CREATE INDEX IF NOT EXISTS idx_sub_cm_cycle ON subscription_cycle_members (deleted_at, cycle_id)',
      'CREATE INDEX IF NOT EXISTS idx_sub_cm_paid ON subscription_cycle_members (deleted_at, is_paid)',
    ];
    for (final sql in statements) {
      await customStatement(sql);
    }
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'gelo_koi.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
