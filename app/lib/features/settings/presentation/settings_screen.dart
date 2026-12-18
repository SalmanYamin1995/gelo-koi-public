import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/services/app_lock_service.dart';
import '../../../core/services/sync_service.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../subscriptions/presentation/subscriptions_providers.dart';
import '../../sync/presentation/sync_providers.dart';
import 'settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(appSettingsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: settingsAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (settings) {
          final repo = ref.read(settingsRepositoryProvider);
          final syncStatus = ref.watch(syncStatusProvider).valueOrNull ??
              ref.read(syncServiceProvider).currentStatus;

          final syncSubtitle = switch (syncStatus.state) {
            SyncConnectionState.online =>
              'Online • ${syncStatus.userEmail}',
            SyncConnectionState.syncing => 'Syncing with backend...',
            SyncConnectionState.offline =>
              'Offline backup • ${syncStatus.pendingCount} pending',
            SyncConnectionState.error =>
              syncStatus.lastError ?? 'Sync error - tap to retry',
            SyncConnectionState.unauthenticated =>
              'Sign in to enable online-first cloud sync',
          };

          final syncIcon = switch (syncStatus.state) {
            SyncConnectionState.online => Icons.cloud_done_outlined,
            SyncConnectionState.syncing => Icons.sync_rounded,
            SyncConnectionState.offline => Icons.cloud_off_outlined,
            SyncConnectionState.error => Icons.error_outline_rounded,
            SyncConnectionState.unauthenticated => Icons.cloud_outlined,
          };

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _sectionHeader(theme, 'Cloud Sync (Online-First)'),
              Card(
                child: ListTile(
                  leading: Icon(syncIcon),
                  title: const Text('Cloud Account & Sync'),
                  subtitle: Text(syncSubtitle),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/cloud-sync'),
                ),
              ),
              const SizedBox(height: 18),
              _sectionHeader(theme, 'Manage'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.account_balance_wallet_outlined),
                      title: const Text('Accounts'),
                      subtitle: const Text('Cash, bKash, Bank & balance adjustments'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/accounts'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.category_outlined),
                      title: const Text('Categories'),
                      subtitle: const Text('Expense & Income categories, reorder, archive'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/categories'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.directions_bus_outlined),
                      title: const Text('Transport Methods & Locations'),
                      subtitle: const Text('Rickshaw, CNG, Bus, Home, University...'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/transport'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _sectionHeader(theme, 'Appearance & Formatting'),
              Card(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.palette_outlined,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 16),
                              Text(
                                'Theme',
                                style: theme.textTheme.bodyLarge,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: SegmentedButton<String>(
                              segments: const [
                                ButtonSegment(
                                  value: 'dark',
                                  label: Text('Dark'),
                                  icon: Icon(Icons.dark_mode_outlined, size: 18),
                                ),
                                ButtonSegment(
                                  value: 'system',
                                  label: Text('System'),
                                  icon: Icon(
                                    Icons.brightness_auto_outlined,
                                    size: 18,
                                  ),
                                ),
                                ButtonSegment(
                                  value: 'light',
                                  label: Text('Light'),
                                  icon: Icon(Icons.light_mode_outlined, size: 18),
                                ),
                              ],
                              selected: {settings.themeMode},
                              onSelectionChanged: (s) {
                                repo.updateSettings(themeMode: s.first);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.format_list_numbered_rounded),
                      title: const Text('Number Grouping'),
                      trailing: DropdownButton<String>(
                        value: settings.numberFormat,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                            value: 'en_IN',
                            child: Text('1,00,000 (BD)'),
                          ),
                          DropdownMenuItem(
                            value: 'en_US',
                            child: Text('100,000 (Intl)'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) repo.updateSettings(numberFormat: v);
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.calendar_month_outlined),
                      title: const Text('Date Format'),
                      trailing: DropdownButton<String>(
                        value: settings.dateFormat,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                            value: 'dd MMM yyyy',
                            child: Text('28 Nov 2026'),
                          ),
                          DropdownMenuItem(
                            value: 'dd/MM/yyyy',
                            child: Text('28/11/2026'),
                          ),
                          DropdownMenuItem(
                            value: 'yyyy-MM-dd',
                            child: Text('2026-11-28'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) repo.updateSettings(dateFormat: v);
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.view_week_outlined),
                      title: const Text('Week Starts On'),
                      trailing: DropdownButton<int>(
                        value: settings.weekStartDay,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                            value: DateTime.saturday,
                            child: Text('Saturday'),
                          ),
                          DropdownMenuItem(
                            value: DateTime.sunday,
                            child: Text('Sunday'),
                          ),
                          DropdownMenuItem(
                            value: DateTime.monday,
                            child: Text('Monday'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) repo.updateSettings(weekStartDay: v);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _sectionHeader(theme, 'Security & Notifications'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.lock_outline_rounded),
                      title: const Text('App Lock (Biometric / PIN)'),
                      subtitle: const Text('Require unlock when opening app'),
                      value: settings.appLockEnabled,
                      onChanged: (enabled) async {
                        if (enabled && settings.pinHash == null) {
                          final pin = await _askPinDialog(context);
                          if (pin == null) return;
                          await repo.updateSettings(
                            appLockEnabled: true,
                            pinHash: () => AppLockService.hashPin(pin),
                          );
                        } else {
                          await repo.updateSettings(appLockEnabled: enabled);
                        }
                      },
                    ),
                    if (settings.appLockEnabled) ...[
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.pin_outlined),
                        title: const Text('Change Fallback PIN'),
                        onTap: () async {
                          final pin = await _askPinDialog(context);
                          if (pin == null) return;
                          await repo.updateSettings(
                            pinHash: () => AppLockService.hashPin(pin),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('PIN updated')),
                            );
                          }
                        },
                      ),
                    ],
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.notifications_outlined),
                      title: const Text('Enable Reminder Notifications'),
                      subtitle: const Text('Grant notification permission'),
                      onTap: () async {
                        final granted = await ref
                            .read(notificationServiceProvider)
                            .requestPermissions();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                granted
                                    ? 'Notifications enabled'
                                    : 'Notification permission denied',
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _sectionHeader(theme, 'Local Backup & Export (Offline)'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.backup_outlined),
                      title: const Text('Export Full Backup (JSON)'),
                      subtitle: const Text('Share or save all app data'),
                      onTap: () async {
                        try {
                          final file = await ref
                              .read(backupServiceProvider)
                              .writeBackupJsonFile();
                          await Share.shareXFiles(
                            [XFile(file.path)],
                            subject: 'Gelo Koi Full Backup',
                          );
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Export failed: $e')),
                            );
                          }
                        }
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.restore_outlined),
                      title: const Text('Import Backup (JSON)'),
                      subtitle: const Text('Validates & skips duplicates by UUID'),
                      onTap: () async {
                        try {
                          final result = await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowedExtensions: ['json'],
                          );
                          final path = result?.files.single.path;
                          if (path == null) return;
                          final raw = await File(path).readAsString();
                          final summary = await ref
                              .read(backupServiceProvider)
                              .importFullJsonString(raw);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Imported ${summary.insertedCount} records (${summary.skippedCount} skipped)',
                                ),
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Import failed: $e')),
                            );
                          }
                        }
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.table_chart_outlined),
                      title: const Text('Export Transactions (CSV)'),
                      subtitle: const Text('Spreadsheet-ready transaction log'),
                      onTap: () async {
                        try {
                          final file = await ref
                              .read(backupServiceProvider)
                              .writeTransactionsCsvFile();
                          await Share.shareXFiles(
                            [XFile(file.path)],
                            subject: 'Gelo Koi Transactions CSV',
                          );
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('CSV export failed: $e')),
                            );
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionHeader(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.tertiary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Future<String?> _askPinDialog(BuildContext context) async {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Set Fallback PIN'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: const InputDecoration(
            labelText: '4–6 digit PIN',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final pin = ctrl.text.trim();
              if (pin.length < 4) return;
              Navigator.of(ctx).pop(pin);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
