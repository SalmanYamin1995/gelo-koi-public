import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import '../utils/id_generator.dart';
import 'app_database.dart';

/// Idempotent initial seeder for accounts, categories, transport seeds, and settings.
class SeedData {
  SeedData._();

  static Future<void> ensureSeeded(AppDatabase db) async {
    await db.transaction(() async {
      final now = DateTime.now().toUtc();

      // Settings singleton
      final existingSettings = await (db.select(db.appSettingsTable)
            ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
          .getSingleOrNull();
      if (existingSettings == null) {
        await db.into(db.appSettingsTable).insert(
              AppSettingsTableCompanion.insert(
                id: AppConstants.defaultSettingsId,
                themeMode: const Value('dark'),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      // Default accounts (Cash, bKash, Bank)
      final accountCount = await db.accounts.count().getSingle();
      if (accountCount == 0) {
        final defaultAccounts = [
          (
            name: 'Cash',
            type: AppConstants.accCash,
            icon: 'payments',
            color: 0xFF059669,
            order: 0,
          ),
          (
            name: 'bKash',
            type: AppConstants.accMobileBanking,
            icon: 'smartphone',
            color: 0xFFDB2777,
            order: 1,
          ),
          (
            name: 'Bank',
            type: AppConstants.accBank,
            icon: 'bank',
            color: 0xFF2563EB,
            order: 2,
          ),
        ];

        for (final acc in defaultAccounts) {
          await db.into(db.accounts).insert(
                AccountsCompanion.insert(
                  id: generateId(),
                  name: acc.name,
                  type: acc.type,
                  initialBalancePaisa: const Value(0),
                  icon: Value(acc.icon),
                  colorHex: Value(acc.color),
                  sortOrder: Value(acc.order),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      // Default categories
      final catCount = await db.categories.count().getSingle();
      if (catCount == 0) {
        final expenseCats = [
          ('Food', 'restaurant', 0xFFEA580C, false, null),
          ('Transport', 'directions_bus', 0xFF0284C7, true, AppConstants.sysKeyTransport),
          ('Shopping', 'shopping_bag', 0xFFDB2777, false, null),
          ('Bills', 'receipt_long', 0xFFD97706, false, null),
          ('Rent', 'home', 0xFF7C3AED, false, null),
          ('Education', 'school', 0xFF2563EB, false, null),
          ('Health', 'medical_services', 0xFFE11D48, false, null),
          ('Entertainment', 'movie', 0xFF9333EA, false, null),
          ('Mobile/Internet', 'wifi', 0xFF0D9488, false, null),
          ('Subscriptions', 'subscriptions', 0xFF4F46E5, true, AppConstants.sysKeySubscriptions),
          ('Personal', 'person', 0xFF65A30D, false, null),
          ('Other', 'category', 0xFF475569, false, null),
        ];

        for (var i = 0; i < expenseCats.length; i++) {
          final c = expenseCats[i];
          await db.into(db.categories).insert(
                CategoriesCompanion.insert(
                  id: generateId(),
                  name: c.$1,
                  type: AppConstants.catExpense,
                  icon: Value(c.$2),
                  colorHex: Value(c.$3),
                  sortOrder: Value(i),
                  isSystem: Value(c.$4),
                  systemKey: Value(c.$5),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }

        final incomeCats = [
          ('Salary', 'work', 0xFF059669),
          ('Freelance', 'laptop', 0xFF0D9488),
          ('Gift', 'redeem', 0xFFDB2777),
          ('Allowance', 'volunteer_activism', 0xFF2563EB),
          ('Other', 'attach_money', 0xFF475569),
        ];

        for (var i = 0; i < incomeCats.length; i++) {
          final c = incomeCats[i];
          await db.into(db.categories).insert(
                CategoriesCompanion.insert(
                  id: generateId(),
                  name: c.$1,
                  type: AppConstants.catIncome,
                  icon: Value(c.$2),
                  colorHex: Value(c.$3),
                  sortOrder: Value(i),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      // Transport methods
      final methodCount = await db.transportMethods.count().getSingle();
      if (methodCount == 0) {
        final methods = [
          ('Rickshaw', 'electric_rickshaw'),
          ('CNG', 'local_taxi'),
          ('Bus', 'directions_bus'),
          ('Uber', 'directions_car'),
          ('Pathao', 'two_wheeler'),
          ('Train', 'train'),
          ('Launch/Boat', 'directions_boat'),
          ('Walking', 'directions_walk'),
          ('Bike', 'pedal_bike'),
          ('Other', 'category'),
        ];
        for (var i = 0; i < methods.length; i++) {
          await db.into(db.transportMethods).insert(
                TransportMethodsCompanion.insert(
                  id: generateId(),
                  name: methods[i].$1,
                  icon: Value(methods[i].$2),
                  sortOrder: Value(i),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      // Transport locations
      final locCount = await db.transportLocations.count().getSingle();
      if (locCount == 0) {
        final locations = ['Home', 'University'];
        for (var i = 0; i < locations.length; i++) {
          await db.into(db.transportLocations).insert(
                TransportLocationsCompanion.insert(
                  id: generateId(),
                  name: locations[i],
                  sortOrder: Value(i),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }
    });
  }
}
