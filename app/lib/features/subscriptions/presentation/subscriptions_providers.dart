import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/services/notification_service.dart';
import '../data/subscription_repository.dart';
import '../domain/subscription_models.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  return SubscriptionRepository(ref.watch(appDatabaseProvider));
});

final subscriptionDashboardProvider =
    StreamProvider<SubscriptionDashboard>((ref) {
  return ref.watch(subscriptionRepositoryProvider).watchDashboard();
});
