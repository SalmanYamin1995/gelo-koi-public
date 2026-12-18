class AppConstants {
  AppConstants._();

  static const String appName = 'Gelo Koi';
  static const String appVersion = '1.0.0+1';

  /// Integer API protocol version sent via `X-API-Version`.
  /// Increment only when adopting a breaking backend API/sync contract change.
  static const int apiVersion = 1;
  static const String apiVersionHeader = 'X-API-Version';
  static const String appVersionHeader = 'X-App-Version';

  static const String currencySymbol = '৳';
  static const String currencyCode = 'BDT';
  static const int paisaPerBdt = 100;

  static const String defaultSettingsId = 'default';

  // Transaction types
  static const String txExpense = 'expense';
  static const String txIncome = 'income';
  static const String txTransfer = 'transfer';
  static const String txDebt = 'debt'; // Filter-only type for balance-affecting debt entries

  // Category types
  static const String catExpense = 'expense';
  static const String catIncome = 'income';

  // System category keys
  static const String sysKeyTransport = 'transport';
  static const String sysKeySubscriptions = 'subscriptions';
  static const String sysKeyAdjustment = 'adjustment';
  static const String sysKeyTransferFee = 'transfer_fee';

  // Account types
  static const String accCash = 'cash';
  static const String accMobileBanking = 'mobile_banking';
  static const String accBank = 'bank';
  static const String accOther = 'other';

  // Debt entry types
  static const String debtLent = 'lent';
  static const String debtCollected = 'collected';
  static const String debtBorrowed = 'borrowed';
  static const String debtRepaid = 'repaid';

  // Subscription statuses
  static const String subActive = 'active';
  static const String subPaused = 'paused';
  static const String subCancelled = 'cancelled';

  // Subscription owner types
  static const String ownerMe = 'me';
  static const String ownerPerson = 'person';

  // Split modes
  static const String splitEqual = 'equal';
  static const String splitCustom = 'custom';
}
