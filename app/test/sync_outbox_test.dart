import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gelo_koi/core/constants/app_constants.dart';
import 'package:gelo_koi/core/database/app_database.dart';
import 'package:gelo_koi/features/accounts/data/account_repository.dart';

void main() {
  late AppDatabase db;
  late AccountRepository accountRepo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    accountRepo = AccountRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Local writes automatically enqueue in sync_outbox for offline backup',
      () async {
    final accId = await accountRepo.createAccount(
      name: 'Cash',
      type: AppConstants.accCash,
      initialBalancePaisa: 50000,
    );

    final outbox = await db.select(db.syncOutboxTable).get();
    expect(
      outbox.any((r) => r.tableNameCol == 'accounts' && r.rowId == accId),
      isTrue,
    );
  });

  test('Trigger suppression prevents re-enqueueing server-pulled rows',
      () async {
    await (db.update(db.syncMetaTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .write(const SyncMetaTableCompanion(suppressTriggers: Value(1)));

    await accountRepo.createAccount(
      name: 'Pulled Bank',
      type: AppConstants.accBank,
      initialBalancePaisa: 100000,
    );

    final outbox = await db.select(db.syncOutboxTable).get();
    expect(outbox, isEmpty);
  });
}
