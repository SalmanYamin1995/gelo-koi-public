import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/id_generator.dart';
import '../domain/subscription_calculator.dart';
import '../domain/subscription_models.dart';

class MemberInput {
  const MemberInput({
    required this.isMe,
    this.personId,
    required this.sharePaisa,
    this.splitMode = AppConstants.splitEqual,
  });

  final bool isMe;
  final String? personId;
  final int sharePaisa;
  final String splitMode;
}

class SubscriptionRepository {
  SubscriptionRepository(this._db);

  final AppDatabase _db;

  Future<String> createSubscription({
    required String name,
    required String icon,
    required int colorHex,
    required int totalAmountPaisa,
    required int startYear,
    required int startMonth,
    required int billingDay,
    required String ownerType,
    String? ownerPersonId,
    String? defaultAccountId,
    String? note,
    int reminderDaysBefore = 2,
    bool reminderEnabled = true,
    required List<MemberInput> members,
  }) async {
    assert(
      SubscriptionCalculator.validateShares(
        totalAmountPaisa,
        members.map((m) => m.sharePaisa).toList(),
      ),
      'Member shares must sum to at least totalAmountPaisa',
    );

    return _db.transaction(() async {
      final now = DateTime.now().toUtc();
      final subId = generateId();

      await _db.into(_db.subscriptions).insert(
            SubscriptionsCompanion.insert(
              id: subId,
              name: name.trim(),
              icon: Value(icon),
              colorHex: Value(colorHex),
              totalAmountPaisa: totalAmountPaisa,
              startYear: startYear,
              startMonth: startMonth,
              billingDay: billingDay.clamp(1, 31),
              ownerType: ownerType,
              ownerPersonId: Value(
                ownerType == AppConstants.ownerPerson ? ownerPersonId : null,
              ),
              defaultAccountId: Value(defaultAccountId),
              note: Value(note?.trim().isEmpty ?? true ? null : note!.trim()),
              reminderDaysBefore: Value(reminderDaysBefore),
              reminderEnabled: Value(reminderEnabled),
              createdAt: now,
              updatedAt: now,
            ),
          );

      for (final m in members) {
        await _db.into(_db.subscriptionMembers).insert(
              SubscriptionMembersCompanion.insert(
                id: generateId(),
                subscriptionId: subId,
                isMe: Value(m.isMe),
                personId: Value(m.isMe ? null : m.personId),
                sharePaisa: m.sharePaisa,
                splitMode: Value(m.splitMode),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      // Initial price history record
      await _db.into(_db.subscriptionPriceHistory).insert(
            SubscriptionPriceHistoryCompanion.insert(
              id: generateId(),
              subscriptionId: subId,
              amountPaisa: totalAmountPaisa,
              effectiveYear: startYear,
              effectiveMonth: startMonth,
              note: const Value('Initial price'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _generateCyclesForSubscriptionInTx(subId, DateTime.now());
      return subId;
    });
  }

  Future<void> updateSubscription({
    required String id,
    required String name,
    required String icon,
    required int colorHex,
    int? totalAmountPaisa,
    required int billingDay,
    required String ownerType,
    String? ownerPersonId,
    String? defaultAccountId,
    required String status,
    DateTime? endDateLocal,
    String? note,
    int reminderDaysBefore = 2,
    bool reminderEnabled = true,
    List<MemberInput>? members,
  }) async {
    await _db.transaction(() async {
      final existingSub = await (_db.select(_db.subscriptions)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (existingSub == null) return;

      final effectiveTotal = totalAmountPaisa ?? existingSub.totalAmountPaisa;
      if (members != null) {
        assert(
          SubscriptionCalculator.validateShares(
            effectiveTotal,
            members.map((m) => m.sharePaisa).toList(),
          ),
          'Member shares must sum to at least totalAmountPaisa',
        );
      }

      final now = DateTime.now().toUtc();
      final nowLocal = now.toLocal();

      await (_db.update(_db.subscriptions)..where((t) => t.id.equals(id)))
          .write(
        SubscriptionsCompanion(
          name: Value(name.trim()),
          icon: Value(icon),
          colorHex: Value(colorHex),
          totalAmountPaisa: totalAmountPaisa != null
              ? Value(totalAmountPaisa)
              : const Value.absent(),
          billingDay: Value(billingDay.clamp(1, 31)),
          ownerType: Value(ownerType),
          ownerPersonId: Value(
            ownerType == AppConstants.ownerPerson ? ownerPersonId : null,
          ),
          defaultAccountId: Value(defaultAccountId),
          status: Value(status),
          endDateUtc: Value(endDateLocal?.toUtc()),
          note: Value(note?.trim().isEmpty ?? true ? null : note!.trim()),
          reminderDaysBefore: Value(reminderDaysBefore),
          reminderEnabled: Value(reminderEnabled),
          updatedAt: Value(now),
        ),
      );

      if (totalAmountPaisa != null &&
          totalAmountPaisa != existingSub.totalAmountPaisa) {
        final currentHistory = await (_db.select(_db.subscriptionPriceHistory)
              ..where(
                (t) =>
                    t.subscriptionId.equals(id) &
                    t.effectiveYear.equals(nowLocal.year) &
                    t.effectiveMonth.equals(nowLocal.month) &
                    t.deletedAt.isNull(),
              ))
            .getSingleOrNull();
        if (currentHistory != null) {
          await (_db.update(_db.subscriptionPriceHistory)
                ..where((t) => t.id.equals(currentHistory.id)))
              .write(
            SubscriptionPriceHistoryCompanion(
              amountPaisa: Value(totalAmountPaisa),
              updatedAt: Value(now),
            ),
          );
        } else {
          await _db.into(_db.subscriptionPriceHistory).insert(
                SubscriptionPriceHistoryCompanion.insert(
                  id: generateId(),
                  subscriptionId: id,
                  amountPaisa: totalAmountPaisa,
                  effectiveYear: nowLocal.year,
                  effectiveMonth: nowLocal.month,
                  note: const Value('Updated price'),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      if (members != null) {
        // Soft-delete previous active member rows
        await (_db.update(_db.subscriptionMembers)
              ..where(
                (t) => t.subscriptionId.equals(id) & t.deletedAt.isNull(),
              ))
            .write(
          SubscriptionMembersCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
          ),
        );

        final insertedMembers = <(String memberId, MemberInput input)>[];
        for (final m in members) {
          final memberId = generateId();
          await _db.into(_db.subscriptionMembers).insert(
                SubscriptionMembersCompanion.insert(
                  id: memberId,
                  subscriptionId: id,
                  isMe: Value(m.isMe),
                  personId: Value(m.isMe ? null : m.personId),
                  sharePaisa: m.sharePaisa,
                  splitMode: Value(m.splitMode),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
          insertedMembers.add((memberId, m));
        }

        // Sync current and future billing cycles so added/removed members
        // and updated shares are reflected without altering past cycles or
        // already-paid records.
        final cycles = await (_db.select(_db.subscriptionCycles)
              ..where(
                (t) => t.subscriptionId.equals(id) & t.deletedAt.isNull(),
              ))
            .get();
        final currentYm = nowLocal.year * 12 + nowLocal.month;

        for (final cycle in cycles) {
          final cycleYm = cycle.cycleYear * 12 + cycle.cycleMonth;
          if (cycleYm < currentYm) continue;

          if (totalAmountPaisa != null && !cycle.providerPaid) {
            await (_db.update(_db.subscriptionCycles)
                  ..where((t) => t.id.equals(cycle.id)))
                .write(
              SubscriptionCyclesCompanion(
                totalAmountPaisa: Value(totalAmountPaisa),
                updatedAt: Value(now),
              ),
            );
          }

          final existingCms = await (_db.select(_db.subscriptionCycleMembers)
                ..where(
                  (t) => t.cycleId.equals(cycle.id) & t.deletedAt.isNull(),
                ))
              .get();

          final matchedCmIds = <String>{};
          for (final (newMemberId, input) in insertedMembers) {
            SubscriptionCycleMember? match;
            for (final cm in existingCms) {
              if (matchedCmIds.contains(cm.id)) continue;
              final sameMember = input.isMe
                  ? cm.isMe
                  : (!cm.isMe && cm.personId == input.personId);
              if (sameMember) {
                match = cm;
                break;
              }
            }

            if (match != null) {
              matchedCmIds.add(match.id);
              final canUpdateShare = !match.isPaid ||
                  (match.isMe && ownerType == AppConstants.ownerMe);
              await (_db.update(_db.subscriptionCycleMembers)
                    ..where((t) => t.id.equals(match!.id)))
                  .write(
                SubscriptionCycleMembersCompanion(
                  memberId: Value(newMemberId),
                  sharePaisa: canUpdateShare
                      ? Value(input.sharePaisa)
                      : const Value.absent(),
                  updatedAt: Value(now),
                ),
              );
            } else {
              final autoPaidMe = input.isMe &&
                  ownerType == AppConstants.ownerMe &&
                  cycle.providerPaid;
              await _db.into(_db.subscriptionCycleMembers).insert(
                    SubscriptionCycleMembersCompanion.insert(
                      id: generateId(),
                      cycleId: cycle.id,
                      memberId: newMemberId,
                      isMe: Value(input.isMe),
                      personId: Value(input.isMe ? null : input.personId),
                      sharePaisa: input.sharePaisa,
                      isPaid: Value(autoPaidMe),
                      paidAtUtc: Value(
                        autoPaidMe ? cycle.providerPaidAtUtc : null,
                      ),
                      createdAt: now,
                      updatedAt: now,
                    ),
                  );
            }
          }

          for (final cm in existingCms) {
            if (matchedCmIds.contains(cm.id)) continue;
            if (!cm.isPaid) {
              await (_db.update(_db.subscriptionCycleMembers)
                    ..where((t) => t.id.equals(cm.id)))
                  .write(
                SubscriptionCycleMembersCompanion(
                  deletedAt: Value(now),
                  updatedAt: Value(now),
                ),
              );
            }
          }
        }
      }
    });
  }

  /// Changes subscription price starting from `(effectiveYear, effectiveMonth)`.
  /// Historical cycles before that month remain untouched.
  Future<void> recordPriceChange({
    required String subscriptionId,
    required int newTotalAmountPaisa,
    required int effectiveYear,
    required int effectiveMonth,
    required List<MemberInput> updatedMembers,
    String? note,
  }) async {
    assert(
      SubscriptionCalculator.validateShares(
        newTotalAmountPaisa,
        updatedMembers.map((m) => m.sharePaisa).toList(),
      ),
    );

    await _db.transaction(() async {
      final now = DateTime.now().toUtc();

      await (_db.update(_db.subscriptions)
            ..where((t) => t.id.equals(subscriptionId)))
          .write(
        SubscriptionsCompanion(
          totalAmountPaisa: Value(newTotalAmountPaisa),
          updatedAt: Value(now),
        ),
      );

      await _db.into(_db.subscriptionPriceHistory).insert(
            SubscriptionPriceHistoryCompanion.insert(
              id: generateId(),
              subscriptionId: subscriptionId,
              amountPaisa: newTotalAmountPaisa,
              effectiveYear: effectiveYear,
              effectiveMonth: effectiveMonth,
              note: Value(note?.trim().isEmpty ?? true ? null : note!.trim()),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Soft-delete old member rows and replace with updated shares
      await (_db.update(_db.subscriptionMembers)
            ..where(
              (t) =>
                  t.subscriptionId.equals(subscriptionId) &
                  t.deletedAt.isNull(),
            ))
          .write(
        SubscriptionMembersCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      for (final m in updatedMembers) {
        await _db.into(_db.subscriptionMembers).insert(
              SubscriptionMembersCompanion.insert(
                id: generateId(),
                subscriptionId: subscriptionId,
                isMe: Value(m.isMe),
                personId: Value(m.isMe ? null : m.personId),
                sharePaisa: m.sharePaisa,
                splitMode: Value(m.splitMode),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    });
  }

  Future<void> softDeleteSubscription(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.subscriptions)..where((t) => t.id.equals(id))).write(
      SubscriptionsCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> restoreSubscription(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.subscriptions)..where((t) => t.id.equals(id))).write(
      SubscriptionsCompanion(
        deletedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  /// Auto-generates missing billing cycles for all active subscriptions up to [upToLocal].
  Future<void> ensureAllCyclesGenerated({DateTime? upToLocal}) async {
    final target = upToLocal ?? DateTime.now();
    await _db.transaction(() async {
      final subs = await (_db.select(_db.subscriptions)
            ..where((t) => t.deletedAt.isNull()))
          .get();
      for (final sub in subs) {
        if (sub.status == AppConstants.subActive) {
          await _generateCyclesForSubscriptionInTx(sub.id, target);
        }
      }
    });
  }

  Future<void> _generateCyclesForSubscriptionInTx(
    String subscriptionId,
    DateTime upToLocal,
  ) async {
    final sub = await (_db.select(_db.subscriptions)
          ..where((t) => t.id.equals(subscriptionId)))
        .getSingleOrNull();
    if (sub == null) return;

    final members = await (_db.select(_db.subscriptionMembers)
          ..where(
            (t) =>
                t.subscriptionId.equals(subscriptionId) & t.deletedAt.isNull(),
          ))
        .get();
    final historyRows = await (_db.select(_db.subscriptionPriceHistory)
          ..where(
            (t) =>
                t.subscriptionId.equals(subscriptionId) & t.deletedAt.isNull(),
          ))
        .get();
    final history = historyRows
        .map(
          (h) => PricePoint(
            effectiveYear: h.effectiveYear,
            effectiveMonth: h.effectiveMonth,
            amountPaisa: h.amountPaisa,
          ),
        )
        .toList();

    final months = SubscriptionCalculator.generateCycleMonths(
      startYear: sub.startYear,
      startMonth: sub.startMonth,
      upToLocal: upToLocal,
      endDateLocal: sub.endDateUtc?.toLocal(),
    );

    final now = DateTime.now().toUtc();
    for (final (y, m) in months) {
      final existing = await (_db.select(_db.subscriptionCycles)
            ..where(
              (t) =>
                  t.subscriptionId.equals(subscriptionId) &
                  t.cycleYear.equals(y) &
                  t.cycleMonth.equals(m) &
                  t.deletedAt.isNull(),
            ))
          .getSingleOrNull();
      if (existing != null) continue;

      final dueLocal = SubscriptionCalculator.billingDateForMonth(
        y,
        m,
        sub.billingDay,
      );
      final effectiveTotal = SubscriptionCalculator.effectivePriceForMonth(
        history: history,
        year: y,
        month: m,
        fallbackAmountPaisa: sub.totalAmountPaisa,
      );

      final cycleId = generateId();
      await _db.into(_db.subscriptionCycles).insert(
            SubscriptionCyclesCompanion.insert(
              id: cycleId,
              subscriptionId: subscriptionId,
              cycleYear: y,
              cycleMonth: m,
              dueDateUtc: dueLocal.toUtc(),
              totalAmountPaisa: effectiveTotal,
              createdAt: now,
              updatedAt: now,
            ),
          );

      final shares = effectiveTotal == sub.totalAmountPaisa
          ? members.map((e) => e.sharePaisa).toList()
          : SubscriptionCalculator.scaleSharesForNewPrice(
              oldShares: members.map((e) => e.sharePaisa).toList(),
              oldTotalPaisa: sub.totalAmountPaisa,
              newTotalPaisa: effectiveTotal,
            );

      for (var i = 0; i < members.length; i++) {
        final mem = members[i];
        await _db.into(_db.subscriptionCycleMembers).insert(
              SubscriptionCycleMembersCompanion.insert(
                id: generateId(),
                cycleId: cycleId,
                memberId: mem.id,
                isMe: Value(mem.isMe),
                personId: Value(mem.personId),
                sharePaisa: shares[i],
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    }
  }

  /// Marks provider payment as paid/unpaid (when I am the owner).
  /// Creates or soft-deletes the linked full-amount expense transaction atomically.
  Future<void> setProviderPaid({
    required String cycleId,
    required bool paid,
    String? accountId,
    bool createTransaction = true,
  }) async {
    await _db.transaction(() async {
      final cycle = await (_db.select(_db.subscriptionCycles)
            ..where((t) => t.id.equals(cycleId)))
          .getSingle();
      final sub = await (_db.select(_db.subscriptions)
            ..where((t) => t.id.equals(cycle.subscriptionId)))
          .getSingle();
      final now = DateTime.now().toUtc();

      if (paid) {
        String? txId = cycle.providerTransactionId;
        if (createTransaction && accountId != null && txId == null) {
          final subCat = await _findSubscriptionCategoryId();
          txId = generateId();
          await _db.into(_db.transactions).insert(
                TransactionsCompanion.insert(
                  id: txId,
                  type: AppConstants.txExpense,
                  amountPaisa: cycle.totalAmountPaisa,
                  accountId: accountId,
                  categoryId: Value(subCat),
                  description: Value(
                    '${sub.name} (${cycle.cycleYear}-${cycle.cycleMonth.toString().padLeft(2, '0')})',
                  ),
                  dateTimeUtc: now,
                  subscriptionCycleId: Value(cycleId),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }

        await (_db.update(_db.subscriptionCycles)
              ..where((t) => t.id.equals(cycleId)))
            .write(
          SubscriptionCyclesCompanion(
            providerPaid: const Value(true),
            providerPaidAtUtc: Value(now),
            providerTransactionId: Value(txId),
            updatedAt: Value(now),
          ),
        );

        // Also mark "Me" cycle member as paid when I pay the provider
        await (_db.update(_db.subscriptionCycleMembers)
              ..where(
                (t) =>
                    t.cycleId.equals(cycleId) &
                    t.isMe.equals(true) &
                    t.deletedAt.isNull(),
              ))
            .write(
          SubscriptionCycleMembersCompanion(
            isPaid: const Value(true),
            paidAtUtc: Value(now),
            updatedAt: Value(now),
          ),
        );
      } else {
        if (cycle.providerTransactionId != null) {
          await (_db.update(_db.transactions)
                ..where((t) => t.id.equals(cycle.providerTransactionId!)))
              .write(
            TransactionsCompanion(
              deletedAt: Value(now),
              updatedAt: Value(now),
            ),
          );
        }

        await (_db.update(_db.subscriptionCycles)
              ..where((t) => t.id.equals(cycleId)))
            .write(
          SubscriptionCyclesCompanion(
            providerPaid: const Value(false),
            providerPaidAtUtc: const Value(null),
            providerTransactionId: const Value(null),
            updatedAt: Value(now),
          ),
        );

        await (_db.update(_db.subscriptionCycleMembers)
              ..where(
                (t) =>
                    t.cycleId.equals(cycleId) &
                    t.isMe.equals(true) &
                    t.deletedAt.isNull(),
              ))
            .write(
          SubscriptionCycleMembersCompanion(
            isPaid: const Value(false),
            paidAtUtc: const Value(null),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  /// Marks a cycle member paid/unpaid inside a single DB transaction.
  /// - If `isMe` and owner is someone else: optionally creates EXPENSE transaction from [accountId].
  /// - If `!isMe` and owner is me: optionally creates INCOME reimbursement transaction into [accountId].
  /// - Un-marking reverses/soft-deletes the linked transaction.
  Future<void> setCycleMemberPaid({
    required String cycleMemberId,
    required bool paid,
    String? accountId,
    bool createTransaction = true,
  }) async {
    await _db.transaction(() async {
      final cm = await (_db.select(_db.subscriptionCycleMembers)
            ..where((t) => t.id.equals(cycleMemberId)))
          .getSingle();
      final cycle = await (_db.select(_db.subscriptionCycles)
            ..where((t) => t.id.equals(cm.cycleId)))
          .getSingle();
      final sub = await (_db.select(_db.subscriptions)
            ..where((t) => t.id.equals(cycle.subscriptionId)))
          .getSingle();
      final now = DateTime.now().toUtc();

      if (paid) {
        String? txId = cm.linkedTransactionId;
        if (createTransaction && accountId != null && txId == null) {
          final isOwnerMe = sub.ownerType == AppConstants.ownerMe;
          if (cm.isMe && !isOwnerMe) {
            // I pay the owner my share -> expense
            final subCat = await _findSubscriptionCategoryId();
            txId = generateId();
            await _db.into(_db.transactions).insert(
                  TransactionsCompanion.insert(
                    id: txId,
                    type: AppConstants.txExpense,
                    amountPaisa: cm.sharePaisa,
                    accountId: accountId,
                    categoryId: Value(subCat),
                    description: Value(
                      '${sub.name} share (${cycle.cycleYear}-${cycle.cycleMonth.toString().padLeft(2, '0')})',
                    ),
                    dateTimeUtc: now,
                    subscriptionCycleId: Value(cycle.id),
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
          } else if (!cm.isMe && isOwnerMe) {
            // Member reimburses me -> income into chosen account
            final person = cm.personId == null
                ? null
                : await (_db.select(_db.people)
                      ..where((t) => t.id.equals(cm.personId!)))
                    .getSingleOrNull();
            final incomeCat = await _findReimbursementIncomeCategoryId();
            txId = generateId();
            await _db.into(_db.transactions).insert(
                  TransactionsCompanion.insert(
                    id: txId,
                    type: AppConstants.txIncome,
                    amountPaisa: cm.sharePaisa,
                    accountId: accountId,
                    categoryId: Value(incomeCat),
                    description: Value(
                      '${sub.name} reimbursement from ${person?.name ?? 'Member'}',
                    ),
                    dateTimeUtc: now,
                    subscriptionCycleId: Value(cycle.id),
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
          }
        }

        await (_db.update(_db.subscriptionCycleMembers)
              ..where((t) => t.id.equals(cycleMemberId)))
            .write(
          SubscriptionCycleMembersCompanion(
            isPaid: const Value(true),
            paidAtUtc: Value(now),
            accountId: Value(accountId),
            linkedTransactionId: Value(txId),
            updatedAt: Value(now),
          ),
        );
      } else {
        if (cm.linkedTransactionId != null) {
          await (_db.update(_db.transactions)
                ..where((t) => t.id.equals(cm.linkedTransactionId!)))
              .write(
            TransactionsCompanion(
              deletedAt: Value(now),
              updatedAt: Value(now),
            ),
          );
        }

        await (_db.update(_db.subscriptionCycleMembers)
              ..where((t) => t.id.equals(cycleMemberId)))
            .write(
          SubscriptionCycleMembersCompanion(
            isPaid: const Value(false),
            paidAtUtc: const Value(null),
            accountId: const Value(null),
            linkedTransactionId: const Value(null),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  Stream<SubscriptionDashboard> watchDashboard() {
    // Watch all subscription-related tables reactively
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: {
        _db.subscriptions,
        _db.subscriptionMembers,
        _db.subscriptionCycles,
        _db.subscriptionCycleMembers,
        _db.subscriptionPriceHistory,
        _db.people,
      },
    ).watch();

    return trigger.asyncMap((_) => _loadDashboard());
  }

  Future<SubscriptionDashboard> _loadDashboard() async {
    final subs = await (_db.select(_db.subscriptions)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    final people = await (_db.select(_db.people)
          ..where((t) => t.deletedAt.isNull()))
        .get();
    final peopleMap = {for (final p in people) p.id: p};

    final allMembers = await (_db.select(_db.subscriptionMembers)
          ..where((t) => t.deletedAt.isNull()))
        .get();
    final allCycles = await (_db.select(_db.subscriptionCycles)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.cycleYear),
            (t) => OrderingTerm.desc(t.cycleMonth),
          ]))
        .get();
    final allCycleMembers = await (_db.select(_db.subscriptionCycleMembers)
          ..where((t) => t.deletedAt.isNull()))
        .get();
    final allHistory = await (_db.select(_db.subscriptionPriceHistory)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.effectiveYear),
            (t) => OrderingTerm.desc(t.effectiveMonth),
          ]))
        .get();

    final summaries = <SubscriptionSummary>[];
    var totalCommitment = 0;
    var myNetCost = 0;
    var othersOweMe = 0;
    var overdueCount = 0;

    for (final sub in subs) {
      final subMembers = allMembers
          .where((m) => m.subscriptionId == sub.id)
          .map(
            (m) => SubscriptionMemberDetail(
              member: m,
              person: m.personId == null ? null : peopleMap[m.personId],
            ),
          )
          .toList();

      final subCycles = allCycles
          .where((c) => c.subscriptionId == sub.id)
          .map((c) {
            final cms = allCycleMembers
                .where((cm) => cm.cycleId == c.id)
                .map(
                  (cm) => CycleMemberDetail(
                    cycleMember: cm,
                    person: cm.personId == null ? null : peopleMap[cm.personId],
                  ),
                )
                .toList();
            return SubscriptionCycleDetail(cycle: c, members: cms);
          })
          .toList();

      final history =
          allHistory.where((h) => h.subscriptionId == sub.id).toList();

      final summary = SubscriptionSummary(
        subscription: sub,
        ownerPerson:
            sub.ownerPersonId == null ? null : peopleMap[sub.ownerPersonId],
        members: subMembers,
        cycles: subCycles,
        priceHistory: history,
      );
      summaries.add(summary);

      if (sub.status == AppConstants.subActive) {
        totalCommitment +=
            summary.isOwnedByMe ? sub.totalAmountPaisa : summary.myMonthlySharePaisa;
        myNetCost += summary.myMonthlyNetCostPaisa;
      }
      othersOweMe += summary.othersOweMePaisa;
      overdueCount += subCycles.where((c) => c.isOverdue).length;
    }

    return SubscriptionDashboard(
      subscriptions: summaries,
      totalMonthlyCommitmentPaisa: totalCommitment,
      myMonthlyNetCostPaisa: myNetCost,
      othersOweMePaisa: othersOweMe,
      overdueCount: overdueCount,
    );
  }

  Future<String?> _findSubscriptionCategoryId() async {
    final cat = await (_db.select(_db.categories)
          ..where(
            (t) =>
                t.systemKey.equals(AppConstants.sysKeySubscriptions) &
                t.deletedAt.isNull(),
          ))
        .getSingleOrNull();
    return cat?.id;
  }

  Future<String?> _findReimbursementIncomeCategoryId() async {
    final other = await (_db.select(_db.categories)
          ..where(
            (t) =>
                t.type.equals(AppConstants.catIncome) &
                t.name.equals('Other') &
                t.deletedAt.isNull(),
          ))
        .getSingleOrNull();
    if (other != null) return other.id;
    final any = await (_db.select(_db.categories)
          ..where(
            (t) =>
                t.type.equals(AppConstants.catIncome) & t.deletedAt.isNull(),
          )
          ..limit(1))
        .getSingleOrNull();
    return any?.id;
  }
}
