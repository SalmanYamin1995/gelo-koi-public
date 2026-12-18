import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../settings/presentation/settings_providers.dart';
import '../domain/account_models.dart';
import 'accounts_providers.dart';
import 'balance_adjustment_sheet.dart';

class AccountsManageScreen extends ConsumerWidget {
  const AccountsManageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(allAccountsWithBalancesProvider);
    final locale = ref.watch(numberFormatLocaleProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Accounts')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAccountForm(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Account'),
      ),
      body: accountsAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (accounts) {
          if (accounts.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.account_balance_wallet_outlined,
              title: 'No accounts yet',
              actionLabel: 'Add Account',
              onAction: () => _showAccountForm(context, ref),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: accounts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = accounts[index];
              final acc = item.account;
              return Card(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.adaptiveAccent(
                      Color(acc.colorHex),
                      Theme.of(context).brightness,
                    ).withValues(alpha: 0.16),
                    child: Icon(
                      IconCatalog.fromKey(acc.icon),
                      color: AppTheme.adaptiveAccent(
                        Color(acc.colorHex),
                        Theme.of(context).brightness,
                      ),
                    ),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          acc.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (acc.isArchived)
                        Chip(
                          label: const Text('Archived'),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                  subtitle: Text(
                    'Current: ${MoneyFormatter.format(item.balancePaisa, numberLocale: locale)}  •  Initial: ${MoneyFormatter.format(acc.initialBalancePaisa, numberLocale: locale)}',
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      final repo = ref.read(accountRepositoryProvider);
                      if (action == 'edit') {
                        await _showAccountForm(context, ref, existing: item);
                      } else if (action == 'adjust') {
                        await showBalanceAdjustmentSheet(context, item);
                      } else if (action == 'unarchive') {
                        await repo.restoreAccount(acc.id);
                      } else if (action == 'delete') {
                        final ok = await showConfirmDeleteDialog(
                          context,
                          title: 'Delete ${acc.name}?',
                          message:
                              'If this account has transactions or debts, it will be archived safely instead of deleted.',
                        );
                        if (!ok || !context.mounted) return;
                        final res = await repo.safeDeleteAccount(acc.id);
                        if (!context.mounted) return;
                        showUndoSnackBar(
                          context,
                          message: res == SafeDeleteResult.archived
                              ? '${acc.name} archived (in use)'
                              : '${acc.name} deleted',
                          onUndo: () => repo.restoreAccount(acc.id),
                        );
                      }
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'adjust',
                        child: Text('Balance adjustment'),
                      ),
                      const PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit account'),
                      ),
                      if (acc.isArchived)
                        const PopupMenuItem(
                          value: 'unarchive',
                          child: Text('Restore account'),
                        )
                      else
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete / Archive'),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showAccountForm(
    BuildContext context,
    WidgetRef ref, {
    AccountWithBalance? existing,
  }) async {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.account.name ?? '');
    final initCtrl = TextEditingController(
      text: existing == null
          ? '0'
          : MoneyFormatter.toInputString(existing.account.initialBalancePaisa),
    );
    var type = existing?.account.type ?? AppConstants.accOther;
    var icon = existing?.account.icon ?? 'wallet';
    var colorHex = existing?.account.colorHex ?? IconCatalog.palette.first;

    const accountIcons = [
      'wallet',
      'payments',
      'smartphone',
      'bank',
      'credit_card',
      'savings',
    ];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 4,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? 'New Account' : 'Edit Account',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Account name'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Enter account name'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: type,
                    decoration: const InputDecoration(labelText: 'Type'),
                    items: const [
                      DropdownMenuItem(
                        value: AppConstants.accCash,
                        child: Text('Cash'),
                      ),
                      DropdownMenuItem(
                        value: AppConstants.accMobileBanking,
                        child: Text('Mobile Banking (bKash/Nagad)'),
                      ),
                      DropdownMenuItem(
                        value: AppConstants.accBank,
                        child: Text('Bank'),
                      ),
                      DropdownMenuItem(
                        value: AppConstants.accOther,
                        child: Text('Other'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => type = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  AmountTextField(
                    controller: initCtrl,
                    label: 'Initial balance',
                    allowZero: true,
                    allowNegative: true,
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final key in accountIcons)
                        ChoiceChip(
                          selected: icon == key,
                          label: Icon(IconCatalog.fromKey(key), size: 20),
                          onSelected: (_) => setState(() => icon = key),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in IconCatalog.palette)
                        GestureDetector(
                          onTap: () => setState(() => colorHex = c),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: Color(c),
                            child: colorHex == c
                                ? const Icon(Icons.check,
                                    size: 16, color: Colors.white)
                                : null,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 50,
                    child: FilledButton(
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) return;
                        final initPaisa = MoneyFormatter.parseToPaisa(
                              initCtrl.text,
                              allowNegative: true,
                            ) ??
                            0;
                        final repo = ref.read(accountRepositoryProvider);
                        if (existing == null) {
                          await repo.createAccount(
                            name: nameCtrl.text,
                            type: type,
                            initialBalancePaisa: initPaisa,
                            icon: icon,
                            colorHex: colorHex,
                          );
                        } else {
                          await repo.updateAccount(
                            id: existing.account.id,
                            name: nameCtrl.text,
                            type: type,
                            initialBalancePaisa: initPaisa,
                            icon: icon,
                            colorHex: colorHex,
                          );
                        }
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
