import '../../../core/database/app_database.dart';

enum SafeDeleteResult { deleted, archived, blocked }

class AccountWithBalance {
  const AccountWithBalance({
    required this.account,
    required this.balancePaisa,
  });

  final Account account;
  final int balancePaisa;
}
