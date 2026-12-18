import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/icon_catalog.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/amount_text_field.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../settings/presentation/settings_providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {};
  bool _saving = false;

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _controllerFor(String id, int initialPaisa) {
    return _controllers.putIfAbsent(
      id,
      () => TextEditingController(
        text: initialPaisa == 0 ? '' : MoneyFormatter.toInputString(initialPaisa),
      ),
    );
  }

  Future<void> _saveAndContinue() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(accountRepositoryProvider);
      for (final entry in _controllers.entries) {
        final raw = entry.value.text.trim();
        final paisa = raw.isEmpty ? 0 : (MoneyFormatter.parseToPaisa(raw) ?? 0);
        await repo.updateAccount(
          id: entry.key,
          initialBalancePaisa: paisa,
        );
      }
      await ref
          .read(settingsRepositoryProvider)
          .updateSettings(onboardingCompleted: true);
      if (mounted) {
        context.go('/home');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsWithBalancesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: accountsAsync.when(
          loading: () => const AsyncLoadingView(),
          error: (e, _) => AsyncErrorView(error: e),
          data: (accounts) {
            return Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const SizedBox(height: 16),
                  Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_rounded,
                      size: 34,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Welcome to Gelo Koi',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Set your starting balances in BDT (৳). You can leave any account at 0 and edit or add more accounts anytime.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 28),
                  for (final item in accounts) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: AppTheme.adaptiveAccent(
                                    Color(item.account.colorHex),
                                    theme.brightness,
                                  ).withValues(alpha: 0.16),
                                  child: Icon(
                                    IconCatalog.fromKey(item.account.icon),
                                    color: AppTheme.adaptiveAccent(
                                      Color(item.account.colorHex),
                                      theme.brightness,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  item.account.name,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            AmountTextField(
                              controller: _controllerFor(
                                item.account.id,
                                item.account.initialBalancePaisa,
                              ),
                              label: 'Starting balance (optional)',
                              allowZero: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 54,
                    child: FilledButton(
                      onPressed: _saving ? null : _saveAndContinue,
                      child: _saving
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2.5),
                            )
                          : const Text('Get Started'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
