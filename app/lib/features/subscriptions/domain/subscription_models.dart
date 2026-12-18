import '../../../core/database/app_database.dart';

class SubscriptionMemberDetail {
  const SubscriptionMemberDetail({
    required this.member,
    this.person,
  });

  final SubscriptionMember member;
  final Person? person;

  String get displayName => member.isMe ? 'Me' : (person?.name ?? 'Unknown');
}

class CycleMemberDetail {
  const CycleMemberDetail({
    required this.cycleMember,
    this.person,
  });

  final SubscriptionCycleMember cycleMember;
  final Person? person;

  String get displayName =>
      cycleMember.isMe ? 'Me' : (person?.name ?? 'Unknown');
}

class SubscriptionCycleDetail {
  const SubscriptionCycleDetail({
    required this.cycle,
    required this.members,
  });

  final SubscriptionCycle cycle;
  final List<CycleMemberDetail> members;

  bool get isOverdue {
    final nowLocal = DateTime.now();
    final today = DateTime(nowLocal.year, nowLocal.month, nowLocal.day);
    final dueLocal = cycle.dueDateUtc.toLocal();
    final dueDay = DateTime(dueLocal.year, dueLocal.month, dueLocal.day);
    return dueDay.isBefore(today) && hasUnpaidMyAction;
  }

  bool get hasUnpaidMyAction =>
      !cycle.providerPaid || members.any((m) => !m.cycleMember.isPaid);

  int get totalMembersSharePaisa =>
      members.fold<int>(0, (s, m) => s + m.cycleMember.sharePaisa);

  /// Extra amount collected above the actual subscription price for this cycle.
  int get surplusPaisa => totalMembersSharePaisa > cycle.totalAmountPaisa
      ? totalMembersSharePaisa - cycle.totalAmountPaisa
      : 0;
}

class SubscriptionSummary {
  const SubscriptionSummary({
    required this.subscription,
    this.ownerPerson,
    required this.members,
    required this.cycles,
    required this.priceHistory,
  });

  final Subscription subscription;
  final Person? ownerPerson;
  final List<SubscriptionMemberDetail> members;
  final List<SubscriptionCycleDetail> cycles;
  final List<SubscriptionPriceHistoryData> priceHistory;

  bool get isOwnedByMe => subscription.ownerType == 'me';

  int get myMonthlySharePaisa {
    for (final m in members) {
      if (m.member.isMe) return m.member.sharePaisa;
    }
    return 0;
  }

  int get totalMembersSharePaisa =>
      members.fold<int>(0, (s, m) => s + m.member.sharePaisa);

  int get othersMonthlySharePaisa => members
      .where((m) => !m.member.isMe)
      .fold<int>(0, (s, m) => s + m.member.sharePaisa);

  /// Extra monthly amount collected above the actual subscription price (when owned by me).
  int get monthlySurplusPaisa {
    if (!isOwnedByMe) return 0;
    final diff = totalMembersSharePaisa - subscription.totalAmountPaisa;
    return diff > 0 ? diff : 0;
  }

  /// Effective monthly net cost to me.
  /// When I am the owner, this is `actualPrice - othersShare`, which can be
  /// negative (indicating net monthly profit) when others pay more than the actual price.
  int get myMonthlyNetCostPaisa => isOwnedByMe
      ? subscription.totalAmountPaisa - othersMonthlySharePaisa
      : myMonthlySharePaisa;

  /// Total unpaid share owed to me across all cycles (when I am the owner).
  int get othersOweMePaisa {
    if (!isOwnedByMe) return 0;
    var sum = 0;
    for (final c in cycles) {
      for (final cm in c.members) {
        if (!cm.cycleMember.isMe && !cm.cycleMember.isPaid) {
          sum += cm.cycleMember.sharePaisa;
        }
      }
    }
    return sum;
  }

  SubscriptionCycleDetail? get latestCycle =>
      cycles.isEmpty ? null : cycles.first;
}

class SubscriptionDashboard {
  const SubscriptionDashboard({
    required this.subscriptions,
    required this.totalMonthlyCommitmentPaisa,
    required this.myMonthlyNetCostPaisa,
    required this.othersOweMePaisa,
    required this.overdueCount,
  });

  final List<SubscriptionSummary> subscriptions;
  final int totalMonthlyCommitmentPaisa;
  final int myMonthlyNetCostPaisa;
  final int othersOweMePaisa;
  final int overdueCount;
}
