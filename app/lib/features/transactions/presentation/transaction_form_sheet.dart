import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../accounts/domain/account_models.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../categories/presentation/categories_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../../transport/presentation/transport_providers.dart';
import '../domain/transaction_models.dart';
import '../domain/transfer_charge_calculator.dart';
import 'transactions_providers.dart';

Future<void> showTransactionFormSheet(
  BuildContext context, {
  TransactionDetail? existing,
  String initialType = AppConstants.txExpense,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _TransactionFormSheet(
      existing: existing,
      initialType: initialType,
    ),
  );
}

class _TransactionFormSheet extends ConsumerStatefulWidget {
  const _TransactionFormSheet({
    this.existing,
    required this.initialType,
  });

  final TransactionDetail? existing;
  final String initialType;

  @override
  ConsumerState<_TransactionFormSheet> createState() =>
      _TransactionFormSheetState();
}

class _TransactionFormSheetState extends ConsumerState<_TransactionFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountCtrl;
  late final TextEditingController _feeCtrl;
  late final TextEditingController _descCtrl;

  late String _type;
  String? _accountId;
  String? _toAccountId;
  String? _categoryId;
  late DateTime _dateTimeLocal;

  // Transport fields
  String? _fromLocationId;
  String? _toLocationId;
  String? _transportMethodId;

  bool _saving = false;
  bool _initializedDefaults = false;
  late bool _addCharge;
  late bool _feeManuallyEdited;

  @override
  void initState() {
    super.initState();
    final tx = widget.existing?.transaction;
    final hasExistingFee = tx != null && tx.feePaisa > 0;
    _type = tx?.type ?? widget.initialType;
    _addCharge = hasExistingFee;
    _feeManuallyEdited = hasExistingFee;
    _amountCtrl = TextEditingController(
      text: tx == null ? '' : MoneyFormatter.toInputString(tx.amountPaisa),
    );
    _feeCtrl = TextEditingController(
      text: hasExistingFee ? MoneyFormatter.toInputString(tx.feePaisa) : '',
    );
    _descCtrl = TextEditingController(text: tx?.description ?? '');
    _accountId = tx?.accountId;
    _toAccountId = tx?.toAccountId;
    _categoryId = tx?.categoryId;
    _dateTimeLocal = tx?.dateTimeUtc.toLocal() ?? DateTime.now();
    _fromLocationId = tx?.transportFromLocationId;
    _toLocationId = tx?.transportToLocationId;
    _transportMethodId = tx?.transportMethodId;
  }

  Account? _findAccount(List<AccountWithBalance> accounts, String? id) {
    if (id == null) return null;
    for (final a in accounts) {
      if (a.account.id == id) return a.account;
    }
    return null;
  }

  void _applyRuleToFeeField(TransferChargeRule? rule) {
    final amountPaisa = MoneyFormatter.parseToPaisa(_amountCtrl.text) ?? 0;
    if (rule == null || amountPaisa <= 0) {
      _feeCtrl.clear();
      return;
    }
    final feePaisa = rule.computeChargePaisa(amountPaisa);
    _feeCtrl.text = feePaisa > 0 ? MoneyFormatter.toInputString(feePaisa) : '';
  }

  void _onTransferRouteChanged(List<AccountWithBalance> accounts) {
    final fromAcc = _findAccount(accounts, _accountId);
    final toAcc = _findAccount(accounts, _toAccountId);
    final rule = TransferChargeCalculator.ruleFor(fromAcc, toAcc);
    if (rule != null) {
      _addCharge = true;
      _feeManuallyEdited = false;
      _applyRuleToFeeField(rule);
    } else {
      _addCharge = false;
      _feeManuallyEdited = false;
      _feeCtrl.clear();
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _feeCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dateTimeLocal,
      firstDate: DateTime(2015),
      lastDate: DateTime(2100),
    );
    if (pickedDate == null || !mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dateTimeLocal),
    );
    setState(() {
      _dateTimeLocal = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime?.hour ?? _dateTimeLocal.hour,
        pickedTime?.minute ?? _dateTimeLocal.minute,
      );
    });
  }

  Future<void> _addLocationInline(bool isFrom) async {
    final ctrl = TextEditingController();
    final createdId = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add New Location'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Location name',
            hintText: 'e.g. Farmgate, Uttara',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (ctrl.text.trim().isEmpty) return;
              final id = await ref
                  .read(transportRepositoryProvider)
                  .createLocation(ctrl.text);
              if (ctx.mounted) Navigator.of(ctx).pop(id);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (createdId != null && mounted) {
      setState(() {
        if (isFrom) {
          _fromLocationId = createdId;
        } else {
          _toLocationId = createdId;
        }
      });
    }
  }

  Future<void> _submit(bool isTransportCategory) async {
    if (!_formKey.currentState!.validate()) return;
    final amountPaisa = MoneyFormatter.parseToPaisa(_amountCtrl.text);
    if (amountPaisa == null || amountPaisa <= 0) return;

    if (_accountId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an account')),
      );
      return;
    }

    if (_type == AppConstants.txTransfer) {
      if (_toAccountId == null || _toAccountId == _accountId) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a different destination account'),
          ),
        );
        return;
      }
    }

    final feePaisa = _type == AppConstants.txTransfer &&
            _addCharge &&
            _feeCtrl.text.isNotEmpty
        ? (MoneyFormatter.parseToPaisa(_feeCtrl.text) ?? 0)
        : 0;

    setState(() => _saving = true);
    try {
      final repo = ref.read(transactionRepositoryProvider);
      if (widget.existing == null) {
        await repo.createTransaction(
          type: _type,
          amountPaisa: amountPaisa,
          accountId: _accountId!,
          toAccountId: _type == AppConstants.txTransfer ? _toAccountId : null,
          categoryId: _type == AppConstants.txTransfer ? null : _categoryId,
          feePaisa: feePaisa,
          description: _descCtrl.text,
          dateTimeLocal: _dateTimeLocal,
          transportFromLocationId: isTransportCategory ? _fromLocationId : null,
          transportToLocationId: isTransportCategory ? _toLocationId : null,
          transportMethodId: isTransportCategory ? _transportMethodId : null,
        );
      } else {
        await repo.updateTransaction(
          id: widget.existing!.transaction.id,
          type: _type,
          amountPaisa: amountPaisa,
          accountId: _accountId!,
          toAccountId: _type == AppConstants.txTransfer ? _toAccountId : null,
          categoryId: _type == AppConstants.txTransfer ? null : _categoryId,
          feePaisa: feePaisa,
          description: _descCtrl.text,
          dateTimeLocal: _dateTimeLocal,
          transportFromLocationId: isTransportCategory ? _fromLocationId : null,
          transportToLocationId: isTransportCategory ? _toLocationId : null,
          transportMethodId: isTransportCategory ? _transportMethodId : null,
        );
      }
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _deleteExisting() async {
    final existing = widget.existing;
    if (existing == null) return;
    final ok = await showConfirmDeleteDialog(
      context,
      title: 'Delete transaction?',
      message: 'This will remove the transaction and update account balances.',
    );
    if (!ok || !mounted) return;
    final repo = ref.read(transactionRepositoryProvider);
    await repo.softDeleteTransaction(existing.transaction.id);
    if (!mounted) return;
    Navigator.of(context).pop();
    showUndoSnackBar(
      context,
      message: 'Transaction deleted',
      onUndo: () => repo.restoreTransaction(existing.transaction.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(accountsWithBalancesProvider).valueOrNull ?? [];
    final expenseCats = ref.watch(expenseCategoriesProvider).valueOrNull ?? [];
    final incomeCats = ref.watch(incomeCategoriesProvider).valueOrNull ?? [];
    final settings = ref.watch(appSettingsProvider).valueOrNull;
    final locations = ref.watch(transportLocationsProvider).valueOrNull ?? [];
    final methods = ref.watch(transportMethodsProvider).valueOrNull ?? [];
    final frequentRoutes = ref.watch(frequentRoutesProvider).valueOrNull ?? [];

    // Default to last used account on new transactions
    if (!_initializedDefaults && accounts.isNotEmpty) {
      _initializedDefaults = true;
      if (_accountId == null) {
        final lastId = settings?.lastUsedAccountId;
        final hasLast = accounts.any((a) => a.account.id == lastId);
        _accountId = hasLast ? lastId : accounts.first.account.id;
      }
      if (_toAccountId == null && accounts.length > 1) {
        _toAccountId = accounts
            .firstWhere(
              (a) => a.account.id != _accountId,
              orElse: () => accounts.first,
            )
            .account
            .id;
      }
      if (widget.existing == null && _type == AppConstants.txTransfer) {
        _onTransferRouteChanged(accounts);
      }
    }

    final fromAccount = _findAccount(accounts, _accountId);
    final toAccount = _findAccount(accounts, _toAccountId);
    final transferRule = _type == AppConstants.txTransfer
        ? TransferChargeCalculator.ruleFor(fromAccount, toAccount)
        : null;
    final parsedAmountPaisa = MoneyFormatter.parseToPaisa(_amountCtrl.text) ?? 0;
    final suggestedChargePaisa = transferRule != null && parsedAmountPaisa > 0
        ? transferRule.computeChargePaisa(parsedAmountPaisa)
        : 0;
    final currentFeePaisa = _addCharge
        ? (MoneyFormatter.parseToPaisa(_feeCtrl.text) ?? 0)
        : 0;
    final locale = ref.watch(numberFormatLocaleProvider);

    final categories =
        _type == AppConstants.txExpense ? expenseCats : incomeCats;
    if (_type != AppConstants.txTransfer &&
        categories.isNotEmpty &&
        !categories.any((c) => c.id == _categoryId)) {
      _categoryId = categories.first.id;
    }

    Category? selectedCat;
    for (final c in categories) {
      if (c.id == _categoryId) {
        selectedCat = c;
        break;
      }
    }
    final isTransport = _type == AppConstants.txExpense &&
        selectedCat?.systemKey == AppConstants.sysKeyTransport;

    final datePattern = ref.watch(dateFormatPatternProvider);
    final formattedDate =
        DateFormat('$datePattern, h:mm a').format(_dateTimeLocal);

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
                          ? 'Quick Add'
                          : 'Edit Transaction',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  if (widget.existing != null)
                    IconButton(
                      onPressed: _deleteExisting,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Type selector
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: AppConstants.txExpense,
                    label: Text('Expense'),
                    icon: Icon(Icons.arrow_upward_rounded, size: 18),
                  ),
                  ButtonSegment(
                    value: AppConstants.txIncome,
                    label: Text('Income'),
                    icon: Icon(Icons.arrow_downward_rounded, size: 18),
                  ),
                  ButtonSegment(
                    value: AppConstants.txTransfer,
                    label: Text('Transfer'),
                    icon: Icon(Icons.swap_horiz_rounded, size: 18),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (s) {
                  setState(() {
                    _type = s.first;
                    _categoryId = null;
                    if (_type == AppConstants.txTransfer) {
                      if (_toAccountId == null || _toAccountId == _accountId) {
                        _toAccountId = accounts
                            .where((a) => a.account.id != _accountId)
                            .map((a) => a.account.id)
                            .firstOrNull;
                      }
                      if (widget.existing == null ||
                          widget.existing!.transaction.type !=
                              AppConstants.txTransfer) {
                        _onTransferRouteChanged(accounts);
                      }
                    }
                  });
                },
              ),
              const SizedBox(height: 14),

              // Large numeric keypad-friendly amount field
              AmountTextField(
                controller: _amountCtrl,
                label: 'Amount',
                autofocus: widget.existing == null,
                large: true,
                onChanged: (_) {
                  if (_type == AppConstants.txTransfer) {
                    setState(() {
                      if (_addCharge && !_feeManuallyEdited) {
                        _applyRuleToFeeField(transferRule);
                      }
                    });
                  }
                },
              ),
              const SizedBox(height: 12),

              // Source account chips (one-handed friendly)
              Text(
                _type == AppConstants.txTransfer ? 'From Account' : 'Account',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final item in accounts)
                    ChoiceChip(
                      selected: _accountId == item.account.id,
                      avatar: Icon(
                        IconCatalog.fromKey(item.account.icon),
                        size: 16,
                      ),
                      label: Text(item.account.name),
                      onSelected: (_) => setState(() {
                        _accountId = item.account.id;
                        if (_type == AppConstants.txTransfer) {
                          if (_toAccountId == _accountId) {
                            _toAccountId = accounts
                                .where((a) => a.account.id != _accountId)
                                .map((a) => a.account.id)
                                .firstOrNull;
                          }
                          _onTransferRouteChanged(accounts);
                        }
                      }),
                    ),
                ],
              ),

              if (_type == AppConstants.txTransfer) ...[
                const SizedBox(height: 12),
                Text(
                  'To Account',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final item in accounts)
                      if (item.account.id != _accountId)
                        ChoiceChip(
                          selected: _toAccountId == item.account.id,
                          avatar: Icon(
                            IconCatalog.fromKey(item.account.icon),
                            size: 16,
                          ),
                          label: Text(item.account.name),
                          onSelected: (_) => setState(() {
                            _toAccountId = item.account.id;
                            _onTransferRouteChanged(accounts);
                          }),
                        ),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'Add transfer charge',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            transferRule != null
                                ? (suggestedChargePaisa > 0
                                    ? '${transferRule.routeLabel} (${transferRule.rateLabel}) • ${MoneyFormatter.format(suggestedChargePaisa, numberLocale: locale)}'
                                    : '${transferRule.routeLabel} (${transferRule.rateLabel})')
                                : 'No standard charge for this transfer',
                          ),
                          value: _addCharge,
                          onChanged: (enabled) {
                            setState(() {
                              _addCharge = enabled;
                              if (enabled &&
                                  _feeCtrl.text.trim().isEmpty &&
                                  transferRule != null) {
                                _feeManuallyEdited = false;
                                _applyRuleToFeeField(transferRule);
                              }
                            });
                          },
                        ),
                        if (_addCharge) ...[
                          const SizedBox(height: 4),
                          AmountTextField(
                            controller: _feeCtrl,
                            label: 'Transfer charge (recorded as expense)',
                            allowZero: true,
                            onChanged: (_) {
                              setState(() {
                                _feeManuallyEdited = true;
                              });
                            },
                          ),
                          if (transferRule != null &&
                              _feeManuallyEdited &&
                              suggestedChargePaisa > 0 &&
                              currentFeePaisa != suggestedChargePaisa) ...[
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
                                visualDensity: VisualDensity.compact,
                                avatar: const Icon(
                                  Icons.auto_fix_high_rounded,
                                  size: 16,
                                ),
                                label: Text(
                                  'Use ${MoneyFormatter.format(suggestedChargePaisa, numberLocale: locale)} (${transferRule.rateLabel})',
                                ),
                                onPressed: () {
                                  setState(() {
                                    _feeManuallyEdited = false;
                                    _applyRuleToFeeField(transferRule);
                                  });
                                },
                              ),
                            ),
                          ],
                          if (parsedAmountPaisa > 0 && currentFeePaisa > 0) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Total deducted from ${fromAccount?.name ?? 'account'}: ${MoneyFormatter.format(parsedAmountPaisa + currentFeePaisa, numberLocale: locale)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),
              ] else ...[
                const SizedBox(height: 12),
                Text('Category', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final cat in categories)
                      ChoiceChip(
                        selected: _categoryId == cat.id,
                        avatar: Icon(
                          IconCatalog.fromKey(cat.icon),
                          size: 16,
                          color: AppTheme.adaptiveAccent(
                            Color(cat.colorHex),
                            Theme.of(context).brightness,
                          ),
                        ),
                        label: Text(cat.name),
                        onSelected: (_) => setState(() => _categoryId = cat.id),
                      ),
                  ],
                ),
              ],

              // Transport extras unlocked when Category == Transport
              if (isTransport) ...[
                const SizedBox(height: 14),
                Card(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.directions_bus_rounded, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              'Transport Details',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        if (frequentRoutes.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Frequent routes (tap to fill)',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              for (final r in frequentRoutes)
                                ActionChip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text(
                                    '${r.fromName} → ${r.toName}${r.methodName != null ? ' (${r.methodName})' : ''}',
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _fromLocationId = r.fromLocationId;
                                      _toLocationId = r.toLocationId;
                                      _transportMethodId = r.methodId;
                                      if (_amountCtrl.text.trim().isEmpty &&
                                          r.avgAmountPaisa > 0) {
                                        _amountCtrl.text =
                                            MoneyFormatter.toInputString(
                                          r.avgAmountPaisa,
                                        );
                                      }
                                    });
                                  },
                                ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String?>(
                                initialValue: locations
                                        .any((l) => l.id == _fromLocationId)
                                    ? _fromLocationId
                                    : null,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'From',
                                ),
                                items: [
                                  const DropdownMenuItem(
                                    value: null,
                                    child: Text('Select...'),
                                  ),
                                  for (final loc in locations)
                                    DropdownMenuItem(
                                      value: loc.id,
                                      child: Text(loc.name),
                                    ),
                                ],
                                onChanged: (v) =>
                                    setState(() => _fromLocationId = v),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Add new location',
                              onPressed: () => _addLocationInline(true),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String?>(
                                initialValue: locations
                                        .any((l) => l.id == _toLocationId)
                                    ? _toLocationId
                                    : null,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'To',
                                ),
                                items: [
                                  const DropdownMenuItem(
                                    value: null,
                                    child: Text('Select...'),
                                  ),
                                  for (final loc in locations)
                                    DropdownMenuItem(
                                      value: loc.id,
                                      child: Text(loc.name),
                                    ),
                                ],
                                onChanged: (v) =>
                                    setState(() => _toLocationId = v),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Add new location',
                              onPressed: () => _addLocationInline(false),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Method',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final m in methods)
                              ChoiceChip(
                                visualDensity: VisualDensity.compact,
                                selected: _transportMethodId == m.id,
                                avatar: Icon(
                                  IconCatalog.fromKey(m.icon),
                                  size: 16,
                                ),
                                label: Text(m.name),
                                onSelected: (sel) => setState(
                                  () => _transportMethodId = sel ? m.id : null,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Description / note (optional)',
                  hintText: 'e.g. Lunch, Rickshaw fare',
                ),
              ),
              const SizedBox(height: 10),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today_rounded),
                title: Text(formattedDate),
                trailing: Text(
                  'Change',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                onTap: _pickDateTime,
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: _saving ? null : () => _submit(isTransport),
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        )
                      : Text(
                          widget.existing == null
                              ? 'Save Transaction'
                              : 'Update Transaction',
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
