import 'package:drift/drift.dart';

/// Base sync-ready audit columns shared by every table.
mixin SyncColumns on Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Accounts extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get type => text()(); // cash, mobile_banking, bank, other
  IntColumn get initialBalancePaisa => integer().withDefault(const Constant(0))();
  TextColumn get icon => text().withDefault(const Constant('wallet'))();
  IntColumn get colorHex => integer().withDefault(const Constant(0xFF0D9488))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}

class Categories extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get type => text()(); // expense, income
  TextColumn get icon => text().withDefault(const Constant('category'))();
  IntColumn get colorHex => integer().withDefault(const Constant(0xFF2563EB))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isSystem => boolean().withDefault(const Constant(false))();
  TextColumn get systemKey => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}

class TransportMethods extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get icon => text().withDefault(const Constant('directions_bus'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}

class TransportLocations extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}

class Transactions extends Table with SyncColumns {
  TextColumn get type => text()(); // expense, income, transfer
  IntColumn get amountPaisa => integer()();
  IntColumn get feePaisa => integer().withDefault(const Constant(0))();
  TextColumn get accountId => text().references(Accounts, #id)();
  TextColumn get toAccountId => text().nullable().references(Accounts, #id)();
  TextColumn get categoryId => text().nullable().references(Categories, #id)();
  TextColumn get description => text().withDefault(const Constant(''))();
  DateTimeColumn get dateTimeUtc => dateTime()();
  BoolColumn get isAdjustment => boolean().withDefault(const Constant(false))();
  TextColumn get relatedTransactionId => text().nullable()();
  TextColumn get subscriptionCycleId => text().nullable()();
  TextColumn get transportFromLocationId =>
      text().nullable().references(TransportLocations, #id)();
  TextColumn get transportToLocationId =>
      text().nullable().references(TransportLocations, #id)();
  TextColumn get transportMethodId =>
      text().nullable().references(TransportMethods, #id)();
}

class People extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get note => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}

class DebtEntries extends Table with SyncColumns {
  TextColumn get personId => text().references(People, #id)();
  TextColumn get accountId => text().references(Accounts, #id)();
  TextColumn get type => text()(); // lent, collected, borrowed, repaid
  IntColumn get amountPaisa => integer()();
  DateTimeColumn get dateTimeUtc => dateTime()();
  DateTimeColumn get dueDateUtc => dateTime().nullable()();
  BoolColumn get reminderEnabled => boolean().withDefault(const Constant(false))();
  BoolColumn get affectsBalance => boolean().withDefault(const Constant(true))();
  TextColumn get note => text().nullable()();
}

class Subscriptions extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get icon => text().withDefault(const Constant('subscriptions'))();
  IntColumn get colorHex => integer().withDefault(const Constant(0xFF7C3AED))();
  IntColumn get totalAmountPaisa => integer()();
  IntColumn get startYear => integer()();
  IntColumn get startMonth => integer()();
  IntColumn get billingDay => integer()();
  TextColumn get ownerType => text()(); // me, person
  TextColumn get ownerPersonId => text().nullable().references(People, #id)();
  TextColumn get defaultAccountId => text().nullable().references(Accounts, #id)();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get endDateUtc => dateTime().nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get reminderDaysBefore => integer().withDefault(const Constant(2))();
  BoolColumn get reminderEnabled => boolean().withDefault(const Constant(true))();
}

class SubscriptionMembers extends Table with SyncColumns {
  TextColumn get subscriptionId => text().references(Subscriptions, #id)();
  BoolColumn get isMe => boolean().withDefault(const Constant(false))();
  TextColumn get personId => text().nullable().references(People, #id)();
  IntColumn get sharePaisa => integer()();
  TextColumn get splitMode => text().withDefault(const Constant('equal'))();
}

class SubscriptionPriceHistory extends Table with SyncColumns {
  TextColumn get subscriptionId => text().references(Subscriptions, #id)();
  IntColumn get amountPaisa => integer()();
  IntColumn get effectiveYear => integer()();
  IntColumn get effectiveMonth => integer()();
  TextColumn get note => text().nullable()();
}

class SubscriptionCycles extends Table with SyncColumns {
  TextColumn get subscriptionId => text().references(Subscriptions, #id)();
  IntColumn get cycleYear => integer()();
  IntColumn get cycleMonth => integer()();
  DateTimeColumn get dueDateUtc => dateTime()();
  IntColumn get totalAmountPaisa => integer()();
  BoolColumn get providerPaid => boolean().withDefault(const Constant(false))();
  DateTimeColumn get providerPaidAtUtc => dateTime().nullable()();
  TextColumn get providerTransactionId =>
      text().nullable().references(Transactions, #id)();
}

class SubscriptionCycleMembers extends Table with SyncColumns {
  TextColumn get cycleId => text().references(SubscriptionCycles, #id)();
  TextColumn get memberId => text().references(SubscriptionMembers, #id)();
  BoolColumn get isMe => boolean().withDefault(const Constant(false))();
  TextColumn get personId => text().nullable().references(People, #id)();
  IntColumn get sharePaisa => integer()();
  BoolColumn get isPaid => boolean().withDefault(const Constant(false))();
  DateTimeColumn get paidAtUtc => dateTime().nullable()();
  TextColumn get accountId => text().nullable().references(Accounts, #id)();
  TextColumn get linkedTransactionId =>
      text().nullable().references(Transactions, #id)();
}

class AppSettingsTable extends Table with SyncColumns {
  @override
  String get tableName => 'app_settings';

  BoolColumn get onboardingCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  TextColumn get dateFormat => text().withDefault(const Constant('dd MMM yyyy'))();
  TextColumn get numberFormat => text().withDefault(const Constant('en_IN'))();
  IntColumn get weekStartDay => integer().withDefault(const Constant(6))();
  BoolColumn get appLockEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get pinHash => text().nullable()();
  TextColumn get lastUsedAccountId => text().nullable()();
}

/// Singleton metadata table storing backend URL, JWT tokens, and sync watermarks.
class SyncMetaTable extends Table {
  @override
  String get tableName => 'sync_meta';

  TextColumn get id => text()(); // singleton 'default'
  TextColumn get baseUrl =>
      text().withDefault(const Constant('http://10.0.2.2:3000'))();
  TextColumn get accessToken => text().nullable()();
  TextColumn get refreshToken => text().nullable()();
  TextColumn get userId => text().nullable()();
  TextColumn get userEmail => text().nullable()();
  TextColumn get userName => text().nullable()();
  DateTimeColumn get lastPulledAtUtc => dateTime().nullable()();
  DateTimeColumn get lastSyncedAtUtc => dateTime().nullable()();
  IntColumn get suppressTriggers => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Offline backup outbox capturing every local insert/update across synced tables.
class SyncOutboxTable extends Table {
  @override
  String get tableName => 'sync_outbox';

  TextColumn get tableNameCol => text().named('table_name')();
  TextColumn get rowId => text().named('row_id')();
  DateTimeColumn get enqueuedAtUtc => dateTime().named('enqueued_at_utc')();

  @override
  Set<Column> get primaryKey => {tableNameCol, rowId};
}
