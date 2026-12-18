import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gelo_koi/core/constants/app_constants.dart';
import 'package:gelo_koi/core/database/app_database.dart';
import 'package:gelo_koi/core/database/seed_data.dart';
import 'package:gelo_koi/features/accounts/data/account_repository.dart';
import 'package:gelo_koi/features/debts/data/debt_repository.dart';
import 'package:gelo_koi/features/subscriptions/data/subscription_repository.dart';
import 'package:gelo_koi/features/subscriptions/domain/subscription_calculator.dart';

void main() {
  test('Billing day clamping handles shorter months and leap years', () {
    expect(
      SubscriptionCalculator.billingDateForMonth(2024, 2, 31),
      DateTime(2024, 2, 29),
    );
    expect(
      SubscriptionCalculator.billingDateForMonth(2025, 2, 31),
      DateTime(2025, 2, 28),
    );
    expect(
      SubscriptionCalculator.billingDateForMonth(2026, 4, 31),
      DateTime(2026, 4, 30),
    );
    expect(
      SubscriptionCalculator.billingDateForMonth(2026, 11, 15),
      DateTime(2026, 11, 15),
    );
  });

  test('Equal share split sums strictly to totalAmountPaisa and surplus shares are allowed', () {
    final shares = SubscriptionCalculator.computeEqualShares(1000, 3);
    expect(shares, [334, 333, 333]);
    expect(SubscriptionCalculator.validateShares(1000, shares), isTrue);
    expect(SubscriptionCalculator.validateShares(1000, [333, 333, 333]), isFalse);
    expect(SubscriptionCalculator.validateShares(1000, [400, 400, 400]), isTrue);
    expect(SubscriptionCalculator.validateShares(1000, [-100, 1200]), isFalse);

    final scaled = SubscriptionCalculator.scaleSharesForNewPrice(
      oldShares: [0, 35000, 35000],
      oldTotalPaisa: 60000,
      newTotalPaisa: 72000,
    );
    expect(scaled, [0, 42000, 42000]);
  });

  test('Price history applies only from effective month forward', () {
    const history = [
      PricePoint(effectiveYear: 2026, effectiveMonth: 1, amountPaisa: 100000),
      PricePoint(effectiveYear: 2026, effectiveMonth: 6, amountPaisa: 120000),
    ];
    expect(
      SubscriptionCalculator.effectivePriceForMonth(
        history: history,
        year: 2026,
        month: 3,
        fallbackAmountPaisa: 120000,
      ),
      100000,
    );
    expect(
      SubscriptionCalculator.effectivePriceForMonth(
        history: history,
        year: 2026,
        month: 6,
        fallbackAmountPaisa: 120000,
      ),
      120000,
    );
    expect(
      SubscriptionCalculator.effectivePriceForMonth(
        history: history,
        year: 2026,
        month: 11,
        fallbackAmountPaisa: 120000,
      ),
      120000,
    );
  });

  test('Marking subscription provider/member paid creates & reverses linked transactions atomically', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureSeeded(db);
    final accountRepo = AccountRepository(db);
    final debtRepo = DebtRepository(db);
    final subRepo = SubscriptionRepository(db);

    final accounts = await accountRepo.getAccountsWithBalances();
    final bkash = accounts.firstWhere((a) => a.account.name == 'bKash').account;
    await accountRepo.updateAccount(id: bkash.id, initialBalancePaisa: 100000); // ৳1000

    final friendId = await debtRepo.createPerson(name: 'Nabil');
    final now = DateTime.now();

    final subId = await subRepo.createSubscription(
      name: 'Netflix',
      icon: 'live_tv',
      colorHex: 0xFFE11D48,
      totalAmountPaisa: 60000, // ৳600
      startYear: now.year,
      startMonth: now.month,
      billingDay: 15,
      ownerType: AppConstants.ownerMe,
      defaultAccountId: bkash.id,
      members: [
        const MemberInput(isMe: true, sharePaisa: 30000),
        MemberInput(isMe: false, personId: friendId, sharePaisa: 30000),
      ],
    );

    final dash = await subRepo.watchDashboard().first;
    final sub = dash.subscriptions.firstWhere((s) => s.subscription.id == subId);
    expect(sub.myMonthlySharePaisa, 30000);
    expect(sub.othersOweMePaisa, 30000);

    final cycle = sub.cycles.first;
    // Pay provider ৳600 from bKash -> bKash becomes ৳400
    await subRepo.setProviderPaid(
      cycleId: cycle.cycle.id,
      paid: true,
      accountId: bkash.id,
    );
    expect(await accountRepo.computeBalancePaisa(bkash.id), 40000);

    // Friend reimburses ৳300 into bKash -> bKash becomes ৳700 (net cost ৳300)
    final friendCm = cycle.members.firstWhere((m) => !m.cycleMember.isMe);
    await subRepo.setCycleMemberPaid(
      cycleMemberId: friendCm.cycleMember.id,
      paid: true,
      accountId: bkash.id,
    );
    expect(await accountRepo.computeBalancePaisa(bkash.id), 70000);

    // Un-mark friend paid -> reverses reimbursement -> bKash back to ৳400
    await subRepo.setCycleMemberPaid(
      cycleMemberId: friendCm.cycleMember.id,
      paid: false,
    );
    expect(await accountRepo.computeBalancePaisa(bkash.id), 40000);

    // Un-mark provider paid -> reverses expense -> bKash back to ৳1000
    await subRepo.setProviderPaid(cycleId: cycle.cycle.id, paid: false);
    expect(await accountRepo.computeBalancePaisa(bkash.id), 100000);

    await db.close();
  });

  test('Editing subscription adds and removes sharing members while preserving past and paid records', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureSeeded(db);
    final accountRepo = AccountRepository(db);
    final debtRepo = DebtRepository(db);
    final subRepo = SubscriptionRepository(db);

    final accounts = await accountRepo.getAccountsWithBalances();
    final bkash = accounts.firstWhere((a) => a.account.name == 'bKash').account;
    final aliceId = await debtRepo.createPerson(name: 'Alice');
    final bobId = await debtRepo.createPerson(name: 'Bob');

    final now = DateTime.now();
    final prevMonth = DateTime(now.year, now.month - 1, 1);

    // Create subscription starting last month with Me + Alice (৳300 each)
    final subId = await subRepo.createSubscription(
      name: 'Spotify Family',
      icon: 'music_note',
      colorHex: 0xFF16A34A,
      totalAmountPaisa: 60000,
      startYear: prevMonth.year,
      startMonth: prevMonth.month,
      billingDay: 10,
      ownerType: AppConstants.ownerMe,
      defaultAccountId: bkash.id,
      members: [
        const MemberInput(isMe: true, sharePaisa: 30000),
        MemberInput(isMe: false, personId: aliceId, sharePaisa: 30000),
      ],
    );

    // 1) Edit to add Bob (now 3 members: ৳200 each)
    await subRepo.updateSubscription(
      id: subId,
      name: 'Spotify Family',
      icon: 'music_note',
      colorHex: 0xFF16A34A,
      totalAmountPaisa: 60000,
      billingDay: 10,
      ownerType: AppConstants.ownerMe,
      defaultAccountId: bkash.id,
      status: AppConstants.subActive,
      members: [
        const MemberInput(isMe: true, sharePaisa: 20000),
        MemberInput(isMe: false, personId: aliceId, sharePaisa: 20000),
        MemberInput(isMe: false, personId: bobId, sharePaisa: 20000),
      ],
    );

    var dash = await subRepo.watchDashboard().first;
    var sub = dash.subscriptions.firstWhere((s) => s.subscription.id == subId);
    expect(sub.members.length, 3);
    expect(sub.myMonthlySharePaisa, 20000);

    // Current month cycle has 3 members (Me, Alice, Bob) at ৳200 each
    var currentCycle = sub.cycles.firstWhere(
      (c) => c.cycle.cycleYear == now.year && c.cycle.cycleMonth == now.month,
    );
    expect(currentCycle.members.length, 3);
    expect(
      currentCycle.members.map((m) => m.cycleMember.personId).toSet(),
      {null, aliceId, bobId},
    );
    expect(
      currentCycle.members.every((m) => m.cycleMember.sharePaisa == 20000),
      isTrue,
    );

    // Past month cycle remains unchanged (still 2 members at ৳300 each)
    final pastCycle = sub.cycles.firstWhere(
      (c) =>
          c.cycle.cycleYear == prevMonth.year &&
          c.cycle.cycleMonth == prevMonth.month,
    );
    expect(pastCycle.members.length, 2);
    expect(
      pastCycle.members.every((m) => m.cycleMember.sharePaisa == 30000),
      isTrue,
    );

    // Mark Alice as paid in the current cycle
    final aliceCurrentCm = currentCycle.members
        .firstWhere((m) => m.cycleMember.personId == aliceId);
    await subRepo.setCycleMemberPaid(
      cycleMemberId: aliceCurrentCm.cycleMember.id,
      paid: true,
      accountId: bkash.id,
    );

    // 2) Edit to remove both Alice (already paid) and Bob (unpaid) -> solo Me (৳600)
    await subRepo.updateSubscription(
      id: subId,
      name: 'Spotify Family',
      icon: 'music_note',
      colorHex: 0xFF16A34A,
      totalAmountPaisa: 60000,
      billingDay: 10,
      ownerType: AppConstants.ownerMe,
      defaultAccountId: bkash.id,
      status: AppConstants.subActive,
      members: [
        const MemberInput(isMe: true, sharePaisa: 60000),
      ],
    );

    dash = await subRepo.watchDashboard().first;
    sub = dash.subscriptions.firstWhere((s) => s.subscription.id == subId);
    expect(sub.members.length, 1);
    expect(sub.myMonthlySharePaisa, 60000);

    currentCycle = sub.cycles.firstWhere(
      (c) => c.cycle.cycleYear == now.year && c.cycle.cycleMonth == now.month,
    );
    // Unpaid Bob was removed; Me updated to ৳600; paid Alice preserved
    expect(
      currentCycle.members.any((m) => m.cycleMember.personId == bobId),
      isFalse,
    );
    final meCurrentCm =
        currentCycle.members.firstWhere((m) => m.cycleMember.isMe);
    expect(meCurrentCm.cycleMember.sharePaisa, 60000);
    final preservedAlice = currentCycle.members
        .firstWhere((m) => m.cycleMember.personId == aliceId);
    expect(preservedAlice.cycleMember.isPaid, isTrue);
    expect(preservedAlice.cycleMember.sharePaisa, 20000);

    await db.close();
  });

  test('Surplus member shares above actual price add extra money to owner account', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureSeeded(db);
    final accountRepo = AccountRepository(db);
    final debtRepo = DebtRepository(db);
    final subRepo = SubscriptionRepository(db);

    final accounts = await accountRepo.getAccountsWithBalances();
    final bkash = accounts.firstWhere((a) => a.account.name == 'bKash').account;
    await accountRepo.updateAccount(id: bkash.id, initialBalancePaisa: 100000); // ৳1000

    final aliceId = await debtRepo.createPerson(name: 'Alice');
    final bobId = await debtRepo.createPerson(name: 'Bob');
    final now = DateTime.now();

    // Actual price ৳600; Alice pays ৳350 + Bob pays ৳350 = ৳700 (৳100 extra)
    final subId = await subRepo.createSubscription(
      name: 'Netflix 4K',
      icon: 'live_tv',
      colorHex: 0xFFE11D48,
      totalAmountPaisa: 60000,
      startYear: now.year,
      startMonth: now.month,
      billingDay: 15,
      ownerType: AppConstants.ownerMe,
      defaultAccountId: bkash.id,
      members: [
        const MemberInput(
          isMe: true,
          sharePaisa: 0,
          splitMode: AppConstants.splitCustom,
        ),
        MemberInput(
          isMe: false,
          personId: aliceId,
          sharePaisa: 35000,
          splitMode: AppConstants.splitCustom,
        ),
        MemberInput(
          isMe: false,
          personId: bobId,
          sharePaisa: 35000,
          splitMode: AppConstants.splitCustom,
        ),
      ],
    );

    final dash = await subRepo.watchDashboard().first;
    final sub = dash.subscriptions.firstWhere((s) => s.subscription.id == subId);
    expect(sub.totalMembersSharePaisa, 70000);
    expect(sub.monthlySurplusPaisa, 10000);
    expect(sub.myMonthlyNetCostPaisa, -10000);
    expect(dash.myMonthlyNetCostPaisa, -10000);
    expect(sub.othersOweMePaisa, 70000);

    // Generated cycle preserves exact shares without shrinking to ৳600
    final cycle = sub.cycles.first;
    expect(cycle.totalMembersSharePaisa, 70000);
    expect(cycle.surplusPaisa, 10000);

    // Pay provider ৳600 from bKash -> ৳400
    await subRepo.setProviderPaid(
      cycleId: cycle.cycle.id,
      paid: true,
      accountId: bkash.id,
    );
    expect(await accountRepo.computeBalancePaisa(bkash.id), 40000);

    // Alice pays ৳350 into bKash -> ৳750
    final aliceCm = cycle.members.firstWhere((m) => m.cycleMember.personId == aliceId);
    await subRepo.setCycleMemberPaid(
      cycleMemberId: aliceCm.cycleMember.id,
      paid: true,
      accountId: bkash.id,
    );
    expect(await accountRepo.computeBalancePaisa(bkash.id), 75000);

    // Bob pays ৳350 into bKash -> ৳1100 (+৳100 extra added to bKash!)
    final bobCm = cycle.members.firstWhere((m) => m.cycleMember.personId == bobId);
    await subRepo.setCycleMemberPaid(
      cycleMemberId: bobCm.cycleMember.id,
      paid: true,
      accountId: bkash.id,
    );
    expect(await accountRepo.computeBalancePaisa(bkash.id), 110000);

    await db.close();
  });
}
