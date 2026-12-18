import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/services/api_client.dart';
import '../../../core/services/sync_service.dart';
import 'sync_providers.dart';

class CloudSyncScreen extends ConsumerStatefulWidget {
  const CloudSyncScreen({super.key});

  @override
  ConsumerState<CloudSyncScreen> createState() => _CloudSyncScreenState();
}

class _CloudSyncScreenState extends ConsumerState<CloudSyncScreen> {
  final _urlCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  bool _isRegisterMode = false;
  bool _busy = false;
  bool _testingUrl = false;
  bool? _urlHealthy;
  String? _formError;
  bool _urlInitialized = false;

  @override
  void dispose() {
    _urlCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _testConnection() async {
    setState(() {
      _testingUrl = true;
      _urlHealthy = null;
    });
    final ok = await ref
        .read(syncServiceProvider)
        .testConnection(_urlCtrl.text.trim());
    if (!mounted) return;
    setState(() {
      _testingUrl = false;
      _urlHealthy = ok;
    });
  }

  Future<void> _submitAuth() async {
    final url = _urlCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;

    if (url.isEmpty || email.isEmpty || password.isEmpty) {
      setState(() => _formError = 'Server URL, email, and password are required.');
      return;
    }

    setState(() {
      _busy = true;
      _formError = null;
    });

    try {
      final sync = ref.read(syncServiceProvider);
      if (_isRegisterMode) {
        await sync.register(
          baseUrl: url,
          email: email,
          password: password,
          name: _nameCtrl.text.trim(),
        );
      } else {
        await sync.login(
          baseUrl: url,
          email: email,
          password: password,
        );
      }
      if (!mounted) return;
      _passwordCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isRegisterMode
                ? 'Account created & synced online!'
                : 'Signed in & synced online!',
          ),
        ),
      );
    } on ApiException catch (e) {
      if (mounted) setState(() => _formError = e.message);
    } catch (e) {
      if (mounted) setState(() => _formError = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = ref.watch(syncStatusProvider).valueOrNull ??
        ref.read(syncServiceProvider).currentStatus;
    final theme = Theme.of(context);

    if (!_urlInitialized) {
      _urlCtrl.text = status.baseUrl;
      _urlInitialized = true;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Cloud Sync (Online-First)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildStatusCard(theme, status),
          const SizedBox(height: 16),
          if (status.isSignedIn)
            _buildSignedInActions(theme, status)
          else
            _buildAuthForm(theme),
        ],
      ),
    );
  }

  Widget _buildStatusCard(ThemeData theme, SyncStatus status) {
    final (Color badgeColor, IconData icon, String label) = switch (status.state) {
      SyncConnectionState.online => (
          const Color(0xFF0D9488),
          Icons.cloud_done_outlined,
          'Online - Synced',
        ),
      SyncConnectionState.syncing => (
          theme.colorScheme.primary,
          Icons.sync_rounded,
          'Syncing...',
        ),
      SyncConnectionState.offline => (
          Colors.amber.shade700,
          Icons.cloud_off_outlined,
          'Offline Backup Mode',
        ),
      SyncConnectionState.error => (
          theme.colorScheme.error,
          Icons.error_outline_rounded,
          'Sync Error',
        ),
      SyncConnectionState.unauthenticated => (
          theme.colorScheme.outline,
          Icons.cloud_outlined,
          'Not Connected (Local Backup Only)',
        ),
    };

    final lastSyncedStr = status.lastSyncedAtUtc != null
        ? DateFormat('dd MMM yyyy, hh:mm a')
            .format(status.lastSyncedAtUtc!.toLocal())
        : 'Never';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: badgeColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: badgeColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (status.isSignedIn) ...[
              Text('Account: ${status.userEmail}', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text('Server: ${status.baseUrl}', style: theme.textTheme.bodySmall),
              const SizedBox(height: 4),
              Text('Last synced: $lastSyncedStr', style: theme.textTheme.bodySmall),
              const SizedBox(height: 4),
              Text(
                'Pending offline changes: ${status.pendingCount}',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: status.pendingCount > 0 ? FontWeight.bold : null,
                ),
              ),
            ] else
              Text(
                'Sign in to your Next.js backend to make the app online-first. '
                'Local SQLite remains active automatically as your offline backup.',
                style: theme.textTheme.bodySmall,
              ),
            if (status.lastError != null) ...[
              const SizedBox(height: 8),
              Text(
                status.lastError!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSignedInActions(ThemeData theme, SyncStatus status) {
    final sync = ref.read(syncServiceProvider);
    final isSyncing = status.state == SyncConnectionState.syncing;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _urlCtrl,
              decoration: InputDecoration(
                labelText: 'Backend Server URL',
                hintText: 'http://10.0.2.2:3000',
                suffixIcon: IconButton(
                  tooltip: 'Save URL',
                  icon: const Icon(Icons.save_outlined),
                  onPressed: () async {
                    await sync.updateBaseUrl(_urlCtrl.text);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Server URL updated')),
                      );
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: isSyncing
                  ? null
                  : () async {
                      final ok = await sync.syncNow();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ok
                                  ? 'Synced with backend'
                                  : 'Offline or sync failed - data kept safely offline',
                            ),
                          ),
                        );
                      }
                    },
              icon: isSyncing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.sync_rounded),
              label: Text(isSyncing ? 'Syncing...' : 'Sync Now'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: isSyncing
                  ? null
                  : () async {
                      await sync.syncNow(forceFullPull: true);
                    },
              icon: const Icon(Icons.cloud_download_outlined),
              label: const Text('Full Pull From Cloud'),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () async {
                await sync.logout();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Signed out (local backup kept)')),
                  );
                }
              },
              icon: Icon(Icons.logout_rounded, color: theme.colorScheme.error),
              label: Text(
                'Sign Out',
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthForm(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Sign In')),
                ButtonSegment(value: true, label: Text('Create Account')),
              ],
              selected: {_isRegisterMode},
              onSelectionChanged: (s) {
                setState(() {
                  _isRegisterMode = s.first;
                  _formError = null;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _urlCtrl,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(
                labelText: 'Backend Server URL',
                helperText: 'Android Emulator: http://10.0.2.2:3000',
                suffixIcon: _testingUrl
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : IconButton(
                        tooltip: 'Test Connection',
                        icon: Icon(
                          _urlHealthy == null
                              ? Icons.wifi_tethering_rounded
                              : _urlHealthy!
                                  ? Icons.check_circle_outline_rounded
                                  : Icons.error_outline_rounded,
                          color: _urlHealthy == null
                              ? null
                              : _urlHealthy!
                                  ? Colors.teal
                                  : theme.colorScheme.error,
                        ),
                        onPressed: _testConnection,
                      ),
              ),
            ),
            const SizedBox(height: 12),
            if (_isRegisterMode) ...[
              TextField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Name (optional)',
                ),
              ),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            if (_formError != null) ...[
              const SizedBox(height: 12),
              Text(
                _formError!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _busy ? null : _submitAuth,
              child: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_isRegisterMode ? 'Create Account & Sync' : 'Sign In & Sync'),
            ),
          ],
        ),
      ),
    );
  }
}
