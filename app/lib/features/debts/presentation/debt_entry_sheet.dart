import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../domain/debt_models.dart';
import 'debts_providers.dart';

Future<void> showDebtEntrySheet(
  BuildContext context, {
  String? preselectedPersonId,
  DebtEntryDetail? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _DebtEntrySheet(
      preselectedPersonId: preselectedPersonId,
      existing: existing,
    ),
  );
}

class _DebtEntrySheet extends ConsumerStatefulWidget {
  const _DebtEntrySheet({
    this.preselectedPersonId,
    this.existing,
  });

  final String? preselectedPersonId;
  final DebtEntryDetail? existing;

  @override
  ConsumerState<_DebtEntrySheet> createState() => _DebtEntrySheetState();
}

class _DebtEntrySheetState extends ConsumerState<_DebtEntrySheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountCtrl;
  late final TextEditingController _noteCtrl;

  late String _type;
  String? _personId;
  String? _accountId;
  late DateTime _dateLocal;
  DateTime? _dueDateLocal;
  late bool _reminderEnabled;
  late bool _affectsBalance;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing?.entry;
    _type = e?.type ?? AppConstants.debtLent;
    _personId = e?.personId ?? widget.preselectedPersonId;
    _accountId = e?.accountId;
    _amountCtrl = TextEditingController(
      text: e == null ? '' : MoneyFormatter.toInputString(e.amountPaisa),
    );
    _noteCtrl = TextEditingController(text: e?.note ?? '');
    _dateLocal = e?.dateTimeUtc.toLocal() ?? DateTime.now();
    _dueDateLocal = e?.dueDateUtc?.toLocal();
    _reminderEnabled = e?.reminderEnabled ?? false;
    _affectsBalance = e?.affectsBalance ?? true;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _quickAddPerson() async {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final createdId = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Person'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone (optional)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              final id = await ref.read(debtRepositoryProvider).createPerson(
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
                  );
              if (ctx.mounted) Navigator.of(ctx).pop(id);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (createdId != null && mounted) {
      setState(() => _personId = createdId);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final amountPaisa = MoneyFormatter.parseToPaisa(_amountCtrl.text);
    if (amountPaisa == null || amountPaisa <= 0) return;
    if (_personId == null || _accountId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a person and an account')),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = ref.read(debtRepositoryProvider);
      if (widget.existing == null) {
        await repo.createDebtEntry(
          personId: _personId!,
          accountId: _accountId!,
          type: _type,
          amountPaisa: amountPaisa,
          dateTimeLocal: _dateLocal,
          dueDateLocal: _dueDateLocal,
          reminderEnabled: _reminderEnabled,
          affectsBalance: _affectsBalance,
          note: _noteCtrl.text,
        );
      } else {
        await repo.updateDebtEntry(
          id: widget.existing!.entry.id,
          personId: _personId!,
          accountId: _accountId!,
          type: _type,
          amountPaisa: amountPaisa,
          dateTimeLocal: _dateLocal,
          dueDateLocal: _dueDateLocal,
          reminderEnabled: _reminderEnabled,
          affectsBalance: _affectsBalance,
          note: _noteCtrl.text,
        );
      }
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final people = ref.watch(peopleProvider).valueOrNull ?? [];
    final accounts = ref.watch(accountsWithBalancesProvider).valueOrNull ?? [];
    final datePattern = ref.watch(dateFormatPatternProvider);

    if (_accountId == null && accounts.isNotEmpty) {
      _accountId = accounts.first.account.id;
    }

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 4,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.existing == null
                          ? 'Record Debt Entry'
                          : 'Edit Debt Entry',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  if (widget.existing != null)
                    IconButton(
                      onPressed: () async {
                        final ok = await showConfirmDeleteDialog(
                          context,
                          title: 'Delete debt entry?',
                          message:
                              'Account balance and person net balance will update automatically.',
                        );
                        if (!ok || !context.mounted) return;
                        final repo = ref.read(debtRepositoryProvider);
                        final id = widget.existing!.entry.id;
                        await repo.softDeleteDebtEntry(id);
                        if (!context.mounted) return;
                        Navigator.of(context).pop();
                        showUndoSnackBar(
                          context,
                          message: 'Debt entry deleted',
                          onUndo: () => repo.restoreDebtEntry(id),
                        );
                      },
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _typeChip(AppConstants.debtLent, 'Lent (Out)'),
                  _typeChip(AppConstants.debtCollected, 'Collected (In)'),
                  _typeChip(AppConstants.debtBorrowed, 'Borrowed (In)'),
                  _typeChip(AppConstants.debtRepaid, 'Repaid (Out)'),
                ],
              ),
              const SizedBox(height: 14),
              AmountTextField(
                controller: _amountCtrl,
                label: 'Amount',
                autofocus: widget.existing == null,
                large: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String?>(
                      initialValue: people.any((p) => p.id == _personId)
                          ? _personId
                          : null,
                      decoration: const InputDecoration(labelText: 'Person'),
                      items: [
                        for (final p in people)
                          DropdownMenuItem(value: p.id, child: Text(p.name)),
                      ],
                      onChanged: (v) => setState(() => _personId = v),
                      validator: (v) => v == null ? 'Select a person' : null,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Add person',
                    onPressed: _quickAddPerson,
                    icon: const Icon(Icons.person_add_alt_1_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Add with transaction'),
                subtitle: Text(
                  _affectsBalance
                      ? 'Updates selected account balance'
                      : 'History only - does not change account balances',
                ),
                value: _affectsBalance,
                onChanged: (v) => setState(() => _affectsBalance = v),
              ),
              if (_affectsBalance) ...[
                const SizedBox(height: 8),
                DropdownButtonFormField<String?>(
                  initialValue: accounts.any((a) => a.account.id == _accountId)
                      ? _accountId
                      : null,
                  decoration: const InputDecoration(labelText: 'Account'),
                  items: [
                    for (final a in accounts)
                      DropdownMenuItem(
                        value: a.account.id,
                        child: Text(a.account.name),
                      ),
                  ],
                  onChanged: (v) => setState(() => _accountId = v),
                ),
              ],
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteCtrl,
                decoration: const InputDecoration(labelText: 'Note (optional)'),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today_rounded),
                title: Text(
                  'Date: ${DateFormat(datePattern).format(_dateLocal)}',
                ),
                trailing: const Text('Change'),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _dateLocal,
                    firstDate: DateTime(2015),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setState(() => _dateLocal = picked);
                  }
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event_available_rounded),
                title: Text(
                  _dueDateLocal == null
                      ? 'Due date (optional)'
                      : 'Due: ${DateFormat(datePattern).format(_dueDateLocal!)}',
                ),
                trailing: _dueDateLocal != null
                    ? IconButton(
                        onPressed: () => setState(() => _dueDateLocal = null),
                        icon: const Icon(Icons.close_rounded),
                      )
                    : const Text('Set'),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate:
                        _dueDateLocal ?? DateTime.now().add(const Duration(days: 7)),
                    firstDate: DateTime(2015),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setState(() => _dueDateLocal = picked);
                  }
                },
              ),
              if (_dueDateLocal != null)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Enable reminder'),
                  value: _reminderEnabled,
                  onChanged: (v) => setState(() => _reminderEnabled = v),
                ),
              const SizedBox(height: 12),
              SizedBox(
                height: 50,
                child: FilledButton(
                  onPressed: _saving ? null : _submit,
                  child: const Text('Save Entry'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _typeChip(String value, String label) {
    return ChoiceChip(
      selected: _type == value,
      label: Text(label),
      onSelected: (_) => setState(() => _type = value),
    );
  }
}
