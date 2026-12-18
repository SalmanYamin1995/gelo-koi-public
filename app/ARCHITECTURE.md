# Architecture Notes

Gelo Koi is an offline-first Flutter app backed by local SQLite (via Drift) with Riverpod for state and `go_router` for navigation. The `../backend` Next.js service is optional and only used when cloud sync is enabled.

## Core design choices

- **Offline first, sync via outbox.** Every table uses UUID v4 primary keys and tracks `created_at`, `updated_at`, and `deleted_at` (soft deletes) in UTC. Local SQLite triggers record mutations in `sync_outbox`, and `SyncService` pushes/pulls deltas using last-write-wins (`updated_at`) when the user is signed in.
- **No mutable balance column.** Account balances are always derived from `initial_balance_paisa` plus all non-deleted transactions and balance-affecting debt entries. This avoids drift when editing or deleting older entries.
- **Money as integer paisa.** All BDT (`৳`) amounts are stored as `int` (`amount * 100`), never `double`.
- **UTC storage, local boundaries.** Timestamps are saved in UTC and converted to local time for display and day/week/month grouping.
- **Atomic multi-table writes.** Operations that touch multiple rows (transfers with fees, subscription payments, backup imports, sync applies) run inside a single Drift `database.transaction(...)`.

## Code layout

Feature-first under `lib/`:

- `lib/core/` - shared plumbing:
  - `constants/` - currency, system keys, icon/color catalog, API version header constants.
  - `database/` - Drift schema (`tables.dart`), database setup & migrations (`app_database.dart`, currently `schemaVersion = 4`), and first-run seeder (`seed_data.dart`).
  - `router/` - `go_router` config with 5 bottom tabs (`StatefulShellRoute`) plus settings/sub-screens.
  - `services/` - `api_client.dart`, `sync_service.dart`, `backup_service.dart` (JSON/CSV), `notification_service.dart`, and `app_lock_service.dart` (biometric + SHA-256 PIN).
  - `theme/`, `utils/`, `widgets/` - Material 3 theme, BDT formatting, date helpers, shared form widgets.
- `lib/features/` - each feature splits into `data/` (repositories), `domain/` (models and pure-Dart calculators), and `presentation/` (Riverpod providers and screens):
  - `onboarding`, `home`, `accounts`, `categories`, `transactions`, `transport`, `debts`, `subscriptions`, `analysis`, `sync`, `settings`.

## Database overview

Full table definitions live in `lib/core/database/tables.dart` and indexes/triggers in `lib/core/database/app_database.dart`. At a high level:

- **Accounts & categories** (`accounts`, `categories`): accounts have types (`cash`, `mobile_banking`, `bank`, `other`) and support archiving when already referenced. System categories (`transport`, `subscriptions`, `adjustment`, `transfer_fee`) are keyed via `system_key`.
- **Transactions** (`transactions`): `expense`, `income`, or `transfer`, with strictly positive `amount_paisa`. Transfers deduct from `account_id` and credit `to_account_id`; if there is a transfer fee (e.g. bKash cash-out), it is stored as a linked `expense` row (`related_transaction_id`) so it automatically shows up in expenses and reduces the source account.
- **Transport** (`transport_methods`, `transport_locations`): optional metadata linked from transactions for frequent routes and transport spending breakdowns.
- **Debts** (`people`, `debt_entries`): entries are `lent`, `collected`, `borrowed`, or `repaid`. Entries marked as affecting balances adjust the linked account (`lent`/`repaid` subtract, `collected`/`borrowed` add) while staying excluded from income/expense P&L. Net position per person is `(lent - collected) - (borrowed - repaid)`.
- **Subscriptions** (`subscriptions`, `subscription_members`, `subscription_price_history`, `subscription_cycles`, `subscription_cycle_members`): tracks solo and shared monthly subscriptions, clamps billing days for shorter months, snapshots historical prices per cycle, and links provider payments or member reimbursements to transactions.
- **Settings & sync** (`app_settings`, `sync_meta`, `sync_outbox`): singleton local preferences, sync watermark/credentials, and queued mutations.

## Tests

Unit tests live under `test/` and cover derived balances, transfer charges, debt netting, subscription cycles/projections, analysis date ranges, and the sync outbox:

```bash
flutter test
```
