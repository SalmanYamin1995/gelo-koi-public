import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../settings/presentation/settings_providers.dart';
import '../domain/account_models.dart';
import 'accounts_providers.dart';

/// Creates an adjustment transaction so the derived balance matches the real balance
/// without altering historical records.
Future<void> showBalanceAdjustmentSheet(
  BuildContext context,
  AccountWithBalance accountWithBalance,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _BalanceAdjustmentSheet(item: accountWithBalance),
  );
}

class _BalanceAdjustmentSheet extends ConsumerStatefulWidget {
  const _BalanceAdjustmentSheet({required this.item});

  final AccountWithBalance item;

  @override
  ConsumerState<_BalanceAdjustmentSheet> createState() =>
      _BalanceAdjustmentSheetState();
}

class _BalanceAdjustmentSheetState
    extends ConsumerState<_BalanceAdjustmentSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _actualCtrl;
  final _noteCtrl = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _actualCtrl = TextEditingController(
      text: MoneyFormatter.toInputString(widget.item.balancePaisa),
    );
  }

  @override
  void dispose() {
    _actualCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final actualPaisa = MoneyFormatter.parseToPaisa(
      _actualCtrl.text,
      allowNegative: true,
    );
    if (actualPaisa == null) return;

    setState(() => _saving = true);
    try {
      final createdId = await ref
          .read(accountRepositoryProvider)
          .createBalanceAdjustment(
            accountId: widget.item.account.id,
            actualBalancePaisa: actualPaisa,
            note: _noteCtrl.text,
          );
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              createdId == null
                  ? 'Balance already matches!'
                  : 'Adjustment transaction recorded',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(numberFormatLocaleProvider);
    final currentFormatted =
        MoneyFormatter.format(widget.item.balancePaisa, numberLocale: locale);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 4,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Adjust ${widget.item.account.name} Balance',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              'Current derived balance: $currentFormatted. Enter the actual balance to record an adjustment transaction.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 16),
            AmountTextField(
              controller: _actualCtrl,
              label: 'Actual real balance',
              allowZero: true,
              allowNegative: true,
              autofocus: true,
              large: true,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _noteCtrl,
              decoration: const InputDecoration(
                labelText: 'Note (optional)',
                hintText: 'e.g. Wallet recount',
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: FilledButton(
                onPressed: _saving ? null : _submit,
                child: const Text('Save Adjustment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
