import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/constants/app_constants.dart';
import 'core/database/app_database.dart';
import 'core/database/database_provider.dart';
import 'core/database/seed_data.dart';
import 'core/router/app_router.dart';
import 'core/services/notification_service.dart';
import 'core/services/sync_service.dart';
import 'features/subscriptions/presentation/subscriptions_providers.dart';
import 'features/sync/presentation/sync_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();
  await SeedData.ensureSeeded(db);

  final settings = await (db.select(db.appSettingsTable)
        ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
      .getSingleOrNull();
  final initialRoute =
      (settings?.onboardingCompleted ?? false) ? '/home' : '/onboarding';

  final notificationService = NotificationService();
  await notificationService.initialize();

  final syncService = SyncService(db);
  await syncService.initialize();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        initialRouteProvider.overrideWithValue(initialRoute),
        notificationServiceProvider.overrideWithValue(notificationService),
        syncServiceProvider.overrideWithValue(syncService),
      ],
      child: const GeloKoiApp(),
    ),
  );
}
