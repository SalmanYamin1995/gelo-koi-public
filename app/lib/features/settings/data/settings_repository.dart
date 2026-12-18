import 'package:drift/drift.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';

class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  Stream<AppSettingsTableData> watchSettings() {
    return (_db.select(_db.appSettingsTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .watchSingle();
  }

  Future<AppSettingsTableData?> getSettings() {
    return (_db.select(_db.appSettingsTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .getSingleOrNull();
  }

  Future<void> updateSettings({
    bool? onboardingCompleted,
    String? themeMode,
    String? dateFormat,
    String? numberFormat,
    int? weekStartDay,
    bool? appLockEnabled,
    String? Function()? pinHash,
    String? lastUsedAccountId,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.appSettingsTable)
          ..where((t) => t.id.equals(AppConstants.defaultSettingsId)))
        .write(
      AppSettingsTableCompanion(
        onboardingCompleted: onboardingCompleted != null
            ? Value(onboardingCompleted)
            : const Value.absent(),
        themeMode: themeMode != null ? Value(themeMode) : const Value.absent(),
        dateFormat:
            dateFormat != null ? Value(dateFormat) : const Value.absent(),
        numberFormat:
            numberFormat != null ? Value(numberFormat) : const Value.absent(),
        weekStartDay:
            weekStartDay != null ? Value(weekStartDay) : const Value.absent(),
        appLockEnabled: appLockEnabled != null
            ? Value(appLockEnabled)
            : const Value.absent(),
        pinHash: pinHash != null ? Value(pinHash()) : const Value.absent(),
        lastUsedAccountId: lastUsedAccountId != null
            ? Value(lastUsedAccountId)
            : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }
}
