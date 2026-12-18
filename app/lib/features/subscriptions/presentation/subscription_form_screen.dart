import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../debts/presentation/debts_providers.dart';
import '../../settings/presentation/settings_providers.dart';
import '../data/subscription_repository.dart';
import '../domain/subscription_calculator.dart';
import '../domain/subscription_models.dart';
import 'subscriptions_providers.dart';

class SubscriptionFormScreen extends ConsumerStatefulWidget {
  const SubscriptionFormScreen({super.key, this.existing});

  final SubscriptionSummary? existing;

  @override
  ConsumerState<SubscriptionFormScreen> createState() =>
      _SubscriptionFormScreenState();
}

class _DraftMember {
  _DraftMember({
    required this.isMe,
    this.personId,
    required this.name,
    required this.controller,
  });

  final bool isMe;
  final String? personId;
  final String name;
  final TextEditingController controller;
}

class _SubscriptionFormScreenState
    extends ConsumerState<SubscriptionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _totalCtrl;
  late final TextEditingController _noteCtrl;

  late String _icon;
  late int _colorHex;
  late int _startYear;
  late int _startMonth;
  late int _billingDay;
  late String _ownerType;
  String? _ownerPersonId;
  String? _defaultAccountId;
  late String _status;
  late int _reminderDays;
  late bool _reminderEnabled;
  String _splitMode = AppConstants.splitEqual;

  final List<_DraftMember> _members = [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final sub = widget.existing?.subscription;
    final now = DateTime.now();
    _nameCtrl = TextEditingController(text: sub?.name ?? '');
    _totalCtrl = TextEditingController(
      text: sub == null ? '' : MoneyFormatter.toInputString(sub.totalAmountPaisa),
    );
    _noteCtrl = TextEditingController(text: sub?.note ?? '');
    _icon = sub?.icon ?? 'subscriptions';
    _colorHex = sub?.colorHex ?? 0xFF7C3AED;
    _startYear = sub?.startYear ?? now.year;
    _startMonth = sub?.startMonth ?? now.month;
    _billingDay = sub?.billingDay ?? now.day;
    _ownerType = sub?.ownerType ?? AppConstants.ownerMe;
    _ownerPersonId = sub?.ownerPersonId;
    _defaultAccountId = sub?.defaultAccountId;
    _status = sub?.status ?? AppConstants.subActive;
    _reminderDays = sub?.reminderDaysBefore ?? 2;
    _reminderEnabled = sub?.reminderEnabled ?? true;

    if (widget.existing != null && widget.existing!.members.isNotEmpty) {
      for (final m in widget.existing!.members) {
        _splitMode = m.member.splitMode;
        _members.add(
          _DraftMember(
            isMe: m.member.isMe,
            personId: m.member.personId,
            name: m.displayName,
            controller: TextEditingController(
              text: MoneyFormatter.toInputString(m.member.sharePaisa),
            ),
          ),
        );
      }
    } else {
      _members.add(
        _DraftMember(
          isMe: true,
          name: 'Me',
          controller: TextEditingController(text: '0'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _totalCtrl.dispose();
    _noteCtrl.dispose();
    for (final m in _members) {
      m.controller.dispose();
    }
    super.dispose();
  }

  void _recomputeEqualSplit() {
    if (_splitMode != AppConstants.splitEqual) return;
    final total = MoneyFormatter.parseToPaisa(_totalCtrl.text) ?? 0;
    final shares =
        SubscriptionCalculator.computeEqualShares(total, _members.length);
    for (var i = 0; i < _members.length; i++) {
      _members[i].controller.text = MoneyFormatter.toInputString(shares[i]);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final totalPaisa = MoneyFormatter.parseToPaisa(_totalCtrl.text);
    if (totalPaisa == null || totalPaisa <= 0) return;

    if (_splitMode == AppConstants.splitEqual) {
      _recomputeEqualSplit();
    }

    final memberInputs = <MemberInput>[];
    for (final m in _members) {
      final share = MoneyFormatter.parseToPaisa(m.controller.text) ?? 0;
      memberInputs.add(
        MemberInput(
          isMe: m.isMe,
          personId: m.personId,
          sharePaisa: share,
          splitMode: _splitMode,
        ),
      );
    }

    if (!SubscriptionCalculator.validateShares(
      totalPaisa,
      memberInputs.map((m) => m.sharePaisa).toList(),
    )) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Member shares must sum to at least the total amount.'),
        ),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = ref.read(subscriptionRepositoryProvider);
      if (widget.existing == null) {
        await repo.createSubscription(
          name: _nameCtrl.text,
          icon: _icon,
          colorHex: _colorHex,
          totalAmountPaisa: totalPaisa,
          startYear: _startYear,
          startMonth: _startMonth,
          billingDay: _billingDay,
          ownerType: _ownerType,
          ownerPersonId: _ownerPersonId,
          defaultAccountId: _defaultAccountId,
          note: _noteCtrl.text,
          reminderDaysBefore: _reminderDays,
          reminderEnabled: _reminderEnabled,
          members: memberInputs,
        );
      } else {
        await repo.updateSubscription(
          id: widget.existing!.subscription.id,
          name: _nameCtrl.text,
          icon: _icon,
          colorHex: _colorHex,
          totalAmountPaisa: totalPaisa,
          billingDay: _billingDay,
          ownerType: _ownerType,
          ownerPersonId: _ownerPersonId,
          defaultAccountId: _defaultAccountId,
          status: _status,
          note: _noteCtrl.text,
          reminderDaysBefore: _reminderDays,
          reminderEnabled: _reminderEnabled,
          members: memberInputs,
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
    final locale = ref.watch(numberFormatLocaleProvider);
    final theme = Theme.of(context);
    final semantic = context.semanticColors;
    final totalPaisa = MoneyFormatter.parseToPaisa(_totalCtrl.text) ?? 0;
    final sharesSum = _members.fold<int>(
      0,
      (s, m) => s + (MoneyFormatter.parseToPaisa(m.controller.text) ?? 0),
    );
    final shareDiff = sharesSum - totalPaisa;
    const subIcons = [
      'subscriptions',
      'live_tv',
      'music_note',
      'cloud',
      'wifi',
      'sports_esports',
      'newspaper',
      'auto_awesome',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existing == null ? 'New Subscription' : 'Edit Subscription',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Subscription name',
                hintText: 'e.g. Netflix, Spotify Family, YouTube',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter a name' : null,
            ),
            const SizedBox(height: 12),
            AmountTextField(
              controller: _totalCtrl,
              label: 'Total monthly amount',
              large: true,
              onChanged: (_) => setState(_recomputeEqualSplit),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int>(
                    initialValue: _billingDay,
                    decoration: const InputDecoration(labelText: 'Billing day'),
                    items: [
                      for (var d = 1; d <= 31; d++)
                        DropdownMenuItem(value: d, child: Text('Day $d')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _billingDay = v);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _ownerType,
                    decoration: const InputDecoration(labelText: 'Owner'),
                    items: const [
                      DropdownMenuItem(
                        value: AppConstants.ownerMe,
                        child: Text('Me'),
                      ),
                      DropdownMenuItem(
                        value: AppConstants.ownerPerson,
                        child: Text('Someone else'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _ownerType = v);
                    },
                  ),
                ),
              ],
            ),
            if (_ownerType == AppConstants.ownerPerson) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String?>(
                initialValue: people.any((p) => p.id == _ownerPersonId)
                    ? _ownerPersonId
                    : null,
                decoration: const InputDecoration(labelText: 'Owner person'),
                items: [
                  for (final p in people)
                    DropdownMenuItem(value: p.id, child: Text(p.name)),
                ],
                onChanged: (v) => setState(() => _ownerPersonId = v),
                validator: (v) => _ownerType == AppConstants.ownerPerson && v == null
                    ? 'Select owner'
                    : null,
              ),
            ],
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: accounts.any((a) => a.account.id == _defaultAccountId)
                  ? _defaultAccountId
                  : null,
              decoration:
                  const InputDecoration(labelText: 'Default payment account'),
              items: [
                const DropdownMenuItem(value: null, child: Text('None')),
                for (final a in accounts)
                  DropdownMenuItem(
                    value: a.account.id,
                    child: Text(a.account.name),
                  ),
              ],
              onChanged: (v) => setState(() => _defaultAccountId = v),
            ),
            if (widget.existing != null) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: const [
                  DropdownMenuItem(
                    value: AppConstants.subActive,
                    child: Text('Active'),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.subPaused,
                    child: Text('Paused'),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.subCancelled,
                    child: Text('Cancelled'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _status = v);
                },
              ),
            ],
            const SizedBox(height: 16),

            // Sharing & Members
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Members & Sharing',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: AppConstants.splitEqual,
                      label: Text('Equal'),
                    ),
                    ButtonSegment(
                      value: AppConstants.splitCustom,
                      label: Text('Custom'),
                    ),
                  ],
                  selected: {_splitMode},
                  onSelectionChanged: (s) {
                    setState(() {
                      _splitMode = s.first;
                      _recomputeEqualSplit();
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < _members.length; i++) ...[
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      _members[i].name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: AmountTextField(
                      controller: _members[i].controller,
                      label: 'Share',
                      allowZero: true,
                      onChanged: (_) {
                        setState(() {
                          if (_splitMode == AppConstants.splitEqual) {
                            _splitMode = AppConstants.splitCustom;
                          }
                        });
                      },
                    ),
                  ),
                  if (!_members[i].isMe)
                    IconButton(
                      onPressed: () {
                        setState(() {
                          final removed = _members.removeAt(i);
                          removed.controller.dispose();
                          _recomputeEqualSplit();
                        });
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            if (totalPaisa > 0) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Text(
                      'Members total: ${MoneyFormatter.format(sharesSum, numberLocale: locale)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (shareDiff > 0)
                      Expanded(
                        child: Text(
                          _ownerType == AppConstants.ownerMe
                              ? '• +${MoneyFormatter.format(shareDiff, numberLocale: locale)} extra to your account'
                              : '• +${MoneyFormatter.format(shareDiff, numberLocale: locale)} extra',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: semantic.income,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    else if (shareDiff < 0)
                      Expanded(
                        child: Text(
                          '• Short by ${MoneyFormatter.format(-shareDiff, numberLocale: locale)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            Align(
              alignment: Alignment.centerLeft,
              child: Builder(
                builder: (context) {
                  final availablePeople = people
                      .where((p) => !_members.any((m) => m.personId == p.id))
                      .toList();
                  return PopupMenuButton<String>(
                    onSelected: (personId) {
                      if (_members.any((m) => m.personId == personId)) return;
                      final person = people.firstWhere((p) => p.id == personId);
                      setState(() {
                        _members.add(
                          _DraftMember(
                            isMe: false,
                            personId: person.id,
                            name: person.name,
                            controller: TextEditingController(text: '0'),
                          ),
                        );
                        _recomputeEqualSplit();
                      });
                    },
                    itemBuilder: (_) => availablePeople.isEmpty
                        ? [
                            PopupMenuItem<String>(
                              enabled: false,
                              child: Text(
                                people.isEmpty
                                    ? 'No people added yet'
                                    : 'All people already added',
                              ),
                            ),
                          ]
                        : [
                            for (final p in availablePeople)
                              PopupMenuItem(value: p.id, child: Text(p.name)),
                          ],
                    child: const Chip(
                      avatar: Icon(Icons.person_add_alt_1_rounded, size: 16),
                      label: Text('Add member from People'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),

            // Icon & Color
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final k in subIcons)
                  ChoiceChip(
                    selected: _icon == k,
                    label: Icon(IconCatalog.fromKey(k), size: 18),
                    onSelected: (_) => setState(() => _icon = k),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in IconCatalog.palette)
                  GestureDetector(
                    onTap: () => setState(() => _colorHex = c),
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Color(c),
                      child: _colorHex == c
                          ? const Icon(Icons.check,
                              size: 14, color: Colors.white)
                          : null,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Due reminder notification'),
              subtitle: Text('$_reminderDays days before due date'),
              value: _reminderEnabled,
              onChanged: (v) => setState(() => _reminderEnabled = v),
            ),
            if (_reminderEnabled)
              Slider(
                min: 0,
                max: 7,
                divisions: 7,
                label: '$_reminderDays days before',
                value: _reminderDays.toDouble(),
                onChanged: (v) => setState(() => _reminderDays = v.round()),
              ),

            TextFormField(
              controller: _noteCtrl,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _saving ? null : _submit,
                child: const Text('Save Subscription'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
