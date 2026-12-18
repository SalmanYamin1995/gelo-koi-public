import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/id_generator.dart';
import '../../accounts/domain/account_models.dart';
import '../domain/debt_models.dart';

class DebtRepository {
  DebtRepository(this._db);

  final AppDatabase _db;

  Stream<List<Person>> watchPeople({bool includeArchived = false}) {
    final q = _db.select(_db.people)
      ..where((t) {
        Expression<bool> cond = t.deletedAt.isNull();
        if (!includeArchived) cond = cond & t.isArchived.equals(false);
        return cond;
      })
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return q.watch();
  }

  Future<String> createPerson({
    required String name,
    String? phone,
    String? note,
  }) async {
    final now = DateTime.now().toUtc();
    final id = generateId();
    await _db.into(_db.people).insert(
          PeopleCompanion.insert(
            id: id,
            name: name.trim(),
            phone: Value(phone?.trim().isEmpty ?? true ? null : phone!.trim()),
            note: Value(note?.trim().isEmpty ?? true ? null : note!.trim()),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updatePerson({
    required String id,
    String? name,
    String? phone,
    String? note,
    bool? isArchived,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.people)..where((t) => t.id.equals(id))).write(
      PeopleCompanion(
        name: name != null ? Value(name.trim()) : const Value.absent(),
        phone: phone != null
            ? Value(phone.trim().isEmpty ? null : phone.trim())
            : const Value.absent(),
        note: note != null
            ? Value(note.trim().isEmpty ? null : note.trim())
            : const Value.absent(),
        isArchived:
            isArchived != null ? Value(isArchived) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  Future<SafeDeleteResult> safeDeletePerson(String id) async {
    return _db.transaction(() async {
      final debtCount = await (_db.selectOnly(_db.debtEntries)
            ..addColumns([_db.debtEntries.id.count()])
            ..where(
              _db.debtEntries.deletedAt.isNull() &
                  _db.debtEntries.personId.equals(id),
            ))
          .map((r) => r.read(_db.debtEntries.id.count()) ?? 0)
          .getSingle();

      final subMemberCount = await (_db.selectOnly(_db.subscriptionMembers)
            ..addColumns([_db.subscriptionMembers.id.count()])
            ..where(
              _db.subscriptionMembers.deletedAt.isNull() &
                  _db.subscriptionMembers.personId.equals(id),
            ))
          .map((r) => r.read(_db.subscriptionMembers.id.count()) ?? 0)
          .getSingle();

      final now = DateTime.now().toUtc();
      if (debtCount > 0 || subMemberCount > 0) {
        await (_db.update(_db.people)..where((t) => t.id.equals(id))).write(
          PeopleCompanion(
            isArchived: const Value(true),
            updatedAt: Value(now),
          ),
        );
        return SafeDeleteResult.archived;
      }

      await (_db.update(_db.people)..where((t) => t.id.equals(id))).write(
        PeopleCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      return SafeDeleteResult.deleted;
    });
  }

  Future<void> restorePerson(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.people)..where((t) => t.id.equals(id))).write(
      PeopleCompanion(
        deletedAt: const Value(null),
        isArchived: const Value(false),
        updatedAt: Value(now),
      ),
    );
  }

  Future<String> createDebtEntry({
    required String personId,
    required String accountId,
    required String type,
    required int amountPaisa,
    required DateTime dateTimeLocal,
    DateTime? dueDateLocal,
    bool reminderEnabled = false,
    bool affectsBalance = true,
    String? note,
  }) async {
    assert(amountPaisa > 0, 'Debt amount must be positive');
    assert(
      type == AppConstants.debtLent ||
          type == AppConstants.debtCollected ||
          type == AppConstants.debtBorrowed ||
          type == AppConstants.debtRepaid,
    );
    final now = DateTime.now().toUtc();
    final id = generateId();
    await _db.into(_db.debtEntries).insert(
          DebtEntriesCompanion.insert(
            id: id,
            personId: personId,
            accountId: accountId,
            type: type,
            amountPaisa: amountPaisa,
            dateTimeUtc: dateTimeLocal.toUtc(),
            dueDateUtc: Value(dueDateLocal?.toUtc()),
            reminderEnabled: Value(reminderEnabled),
            affectsBalance: Value(affectsBalance),
            note: Value(note?.trim().isEmpty ?? true ? null : note!.trim()),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updateDebtEntry({
    required String id,
    required String personId,
    required String accountId,
    required String type,
    required int amountPaisa,
    required DateTime dateTimeLocal,
    DateTime? dueDateLocal,
    bool reminderEnabled = false,
    bool affectsBalance = true,
    String? note,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.debtEntries)..where((t) => t.id.equals(id))).write(
      DebtEntriesCompanion(
        personId: Value(personId),
        accountId: Value(accountId),
        type: Value(type),
        amountPaisa: Value(amountPaisa),
        dateTimeUtc: Value(dateTimeLocal.toUtc()),
        dueDateUtc: Value(dueDateLocal?.toUtc()),
        reminderEnabled: Value(reminderEnabled),
        affectsBalance: Value(affectsBalance),
        note: Value(note?.trim().isEmpty ?? true ? null : note!.trim()),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> softDeleteDebtEntry(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.debtEntries)..where((t) => t.id.equals(id))).write(
      DebtEntriesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> restoreDebtEntry(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.debtEntries)..where((t) => t.id.equals(id))).write(
      DebtEntriesCompanion(
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Stream<List<DebtEntryDetail>> watchDebtEntries({
    String? personId,
    DateTime? startUtc,
    DateTime? endExclusiveUtc,
  }) {
    final q = _db.select(_db.debtEntries).join([
      innerJoin(_db.people, _db.people.id.equalsExp(_db.debtEntries.personId)),
      innerJoin(
        _db.accounts,
        _db.accounts.id.equalsExp(_db.debtEntries.accountId),
      ),
    ]);

    Expression<bool> cond = _db.debtEntries.deletedAt.isNull();
    if (personId != null) {
      cond = cond & _db.debtEntries.personId.equals(personId);
    }
    if (startUtc != null) {
      cond = cond &
          _db.debtEntries.dateTimeUtc.isBiggerOrEqualValue(startUtc.toUtc());
    }
    if (endExclusiveUtc != null) {
      cond = cond &
          _db.debtEntries.dateTimeUtc
              .isSmallerThanValue(endExclusiveUtc.toUtc());
    }

    q
      ..where(cond)
      ..orderBy([
        OrderingTerm.desc(_db.debtEntries.dateTimeUtc),
        OrderingTerm.desc(_db.debtEntries.createdAt),
      ]);

    return q.watch().map((rows) {
      return rows
          .map(
            (r) => DebtEntryDetail(
              entry: r.readTable(_db.debtEntries),
              person: r.readTable(_db.people),
              account: r.readTable(_db.accounts),
            ),
          )
          .toList();
    });
  }

  /// Reactive debt dashboard netting both directions per person.
  Stream<DebtDashboardSummary> watchDebtDashboard() {
    final q = _db.customSelect(
      '''
      SELECT
        p.*,
        COALESCE(SUM(CASE WHEN d.type = 'lent' THEN d.amount_paisa ELSE 0 END), 0) AS total_lent,
        COALESCE(SUM(CASE WHEN d.type = 'collected' THEN d.amount_paisa ELSE 0 END), 0) AS total_collected,
        COALESCE(SUM(CASE WHEN d.type = 'borrowed' THEN d.amount_paisa ELSE 0 END), 0) AS total_borrowed,
        COALESCE(SUM(CASE WHEN d.type = 'repaid' THEN d.amount_paisa ELSE 0 END), 0) AS total_repaid,
        MAX(d.date_time_utc) AS last_activity
      FROM people p
      LEFT JOIN debt_entries d
        ON d.person_id = p.id AND d.deleted_at IS NULL
      WHERE p.deleted_at IS NULL AND p.is_archived = 0
      GROUP BY p.id
      ''',
      readsFrom: {_db.people, _db.debtEntries},
    );

    return q.watch().map((rows) {
      final summaries = rows.map((row) {
        final person = _db.people.map(row.data);
        final lastAct = row.readNullable<DateTime>('last_activity');
        return PersonDebtSummary(
          person: person,
          totalLentPaisa: row.read<int>('total_lent'),
          totalCollectedPaisa: row.read<int>('total_collected'),
          totalBorrowedPaisa: row.read<int>('total_borrowed'),
          totalRepaidPaisa: row.read<int>('total_repaid'),
          lastActivityUtc: lastAct,
        );
      }).toList();

      summaries.sort(
        (a, b) => b.netOwedToMePaisa.abs().compareTo(a.netOwedToMePaisa.abs()),
      );

      var totalOwedToMe = 0;
      var totalIOwe = 0;
      for (final s in summaries) {
        if (s.netOwedToMePaisa > 0) {
          totalOwedToMe += s.netOwedToMePaisa;
        } else if (s.netOwedToMePaisa < 0) {
          totalIOwe += -s.netOwedToMePaisa;
        }
      }

      return DebtDashboardSummary(
        totalOwedToMePaisa: totalOwedToMe,
        totalIOwePaisa: totalIOwe,
        people: summaries,
      );
    });
  }
}
