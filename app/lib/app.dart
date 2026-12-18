import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/lock_screen.dart';
import 'features/settings/presentation/settings_providers.dart';
import 'features/sync/presentation/sync_providers.dart';

class GeloKoiApp extends ConsumerStatefulWidget {
  const GeloKoiApp({super.key});

  @override
  ConsumerState<GeloKoiApp> createState() => _GeloKoiAppState();
}

class _GeloKoiAppState extends ConsumerState<GeloKoiApp> {
  late final AppLifecycleListener _lifecycleListener;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        final sync = ref.read(syncServiceProvider);
        if (sync.currentStatus.isSignedIn) {
          sync.syncNow();
        }
      },
    );
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);
    final settings = ref.watch(appSettingsProvider).valueOrNull;
    final unlocked = ref.watch(isAppUnlockedProvider);

    final mustLock = (settings?.appLockEnabled ?? false) && !unlocked;

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      builder: (context, child) {
        if (mustLock) return const LockScreen();
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
