import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/subscriptions/domain/subscription_models.dart';
import '../utils/money_formatter.dart';

class NotificationService {
  NotificationService();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    tz.initializeTimeZones();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    try {
      await _plugin.initialize(settings);
      _initialized = true;
    } catch (_) {
      // Safe fallback in headless/test environments
    }
  }

  Future<bool> requestPermissions() async {
    try {
      if (Platform.isAndroid) {
        final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        return await androidPlugin?.requestNotificationsPermission() ?? true;
      }
      if (Platform.isIOS) {
        final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        return await iosPlugin?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            true;
      }
    } catch (_) {
      return false;
    }
    return true;
  }

  /// Schedules local notifications for upcoming subscription dues and unpaid members.
  Future<void> syncSubscriptionReminders(
    List<SubscriptionSummary> subscriptions,
  ) async {
    if (!_initialized) return;
    try {
      await _plugin.cancelAll();
      final now = DateTime.now();

      for (final summary in subscriptions) {
        final sub = summary.subscription;
        if (!sub.reminderEnabled || sub.status != 'active') continue;

        final latest = summary.latestCycle;
        if (latest == null) continue;

        final dueLocal = latest.cycle.dueDateUtc.toLocal();
        final remindDate = DateTime(
          dueLocal.year,
          dueLocal.month,
          dueLocal.day - sub.reminderDaysBefore,
          9,
          0,
        );

        if (remindDate.isAfter(now) && latest.hasUnpaidMyAction) {
          final id = sub.id.hashCode & 0x7FFFFFFF;
          final amountStr = MoneyFormatter.format(
            summary.isOwnedByMe
                ? latest.cycle.totalAmountPaisa
                : summary.myMonthlySharePaisa,
          );
          await _plugin.zonedSchedule(
            id,
            '${sub.name} due soon',
            '$amountStr is due on ${dueLocal.day}/${dueLocal.month}/${dueLocal.year}',
            tz.TZDateTime.from(remindDate, tz.local),
            const NotificationDetails(
              android: AndroidNotificationDetails(
                'subscription_reminders',
                'Subscription Reminders',
                channelDescription: 'Upcoming subscription due date reminders',
                importance: Importance.high,
                priority: Priority.high,
              ),
              iOS: DarwinNotificationDetails(),
            ),
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
          );
        }
      }
    } catch (_) {
      // Ignore on unsupported desktop/test platforms
    }
  }
}
