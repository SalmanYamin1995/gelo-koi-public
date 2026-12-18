import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/services/app_lock_service.dart';
import '../../../core/services/backup_service.dart';
import '../data/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(appDatabaseProvider));
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(ref.watch(appDatabaseProvider));
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  return AppLockService();
});

final appSettingsProvider = StreamProvider<AppSettingsTableData>((ref) {
  return ref.watch(settingsRepositoryProvider).watchSettings();
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(appSettingsProvider).valueOrNull;
  switch (settings?.themeMode) {
    case 'light':
      return ThemeMode.light;
    case 'system':
      return ThemeMode.system;
    case 'dark':
    default:
      return ThemeMode.dark;
  }
});

final numberFormatLocaleProvider = Provider<String>((ref) {
  return ref.watch(appSettingsProvider).valueOrNull?.numberFormat ?? 'en_IN';
});

final dateFormatPatternProvider = Provider<String>((ref) {
  return ref.watch(appSettingsProvider).valueOrNull?.dateFormat ??
      'dd MMM yyyy';
});

final weekStartDayProvider = Provider<int>((ref) {
  return ref.watch(appSettingsProvider).valueOrNull?.weekStartDay ??
      DateTime.saturday;
});

final isAppUnlockedProvider = StateProvider<bool>((ref) => false);
