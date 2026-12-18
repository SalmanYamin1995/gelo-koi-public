-- CreateTable
CREATE TABLE "users" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password_hash" TEXT NOT NULL,
    "name" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "refresh_tokens" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "token_hash" TEXT NOT NULL,
    "expires_at" TIMESTAMP(3) NOT NULL,
    "revoked_at" TIMESTAMP(3),
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "refresh_tokens_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "accounts" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "initial_balance_paisa" BIGINT NOT NULL DEFAULT 0,
    "icon" TEXT NOT NULL DEFAULT 'wallet',
    "color_hex" BIGINT NOT NULL DEFAULT 4279080072,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "accounts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "categories" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "icon" TEXT NOT NULL DEFAULT 'category',
    "color_hex" BIGINT NOT NULL DEFAULT 4280640491,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "system_key" TEXT,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "categories_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "transport_methods" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "icon" TEXT NOT NULL DEFAULT 'directions_bus',
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "transport_methods_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "transport_locations" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "transport_locations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "people" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "phone" TEXT,
    "note" TEXT,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "people_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "transactions" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "amount_paisa" BIGINT NOT NULL,
    "fee_paisa" BIGINT NOT NULL DEFAULT 0,
    "account_id" TEXT NOT NULL,
    "to_account_id" TEXT,
    "category_id" TEXT,
    "description" TEXT NOT NULL DEFAULT '',
    "date_time_utc" TIMESTAMP(3) NOT NULL,
    "is_adjustment" BOOLEAN NOT NULL DEFAULT false,
    "related_transaction_id" TEXT,
    "subscription_cycle_id" TEXT,
    "transport_from_location_id" TEXT,
    "transport_to_location_id" TEXT,
    "transport_method_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "transactions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "debt_entries" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "person_id" TEXT NOT NULL,
    "account_id" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "amount_paisa" BIGINT NOT NULL,
    "date_time_utc" TIMESTAMP(3) NOT NULL,
    "due_date_utc" TIMESTAMP(3),
    "reminder_enabled" BOOLEAN NOT NULL DEFAULT false,
    "affects_balance" BOOLEAN NOT NULL DEFAULT true,
    "note" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "debt_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "subscriptions" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "icon" TEXT NOT NULL DEFAULT 'subscriptions',
    "color_hex" BIGINT NOT NULL DEFAULT 4286331629,
    "total_amount_paisa" BIGINT NOT NULL,
    "start_year" INTEGER NOT NULL,
    "start_month" INTEGER NOT NULL,
    "billing_day" INTEGER NOT NULL,
    "owner_type" TEXT NOT NULL,
    "owner_person_id" TEXT,
    "default_account_id" TEXT,
    "status" TEXT NOT NULL DEFAULT 'active',
    "end_date_utc" TIMESTAMP(3),
    "note" TEXT,
    "reminder_days_before" INTEGER NOT NULL DEFAULT 2,
    "reminder_enabled" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "subscriptions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "subscription_members" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "subscription_id" TEXT NOT NULL,
    "is_me" BOOLEAN NOT NULL DEFAULT false,
    "person_id" TEXT,
    "share_paisa" BIGINT NOT NULL,
    "split_mode" TEXT NOT NULL DEFAULT 'equal',
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "subscription_members_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "subscription_price_history" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "subscription_id" TEXT NOT NULL,
    "amount_paisa" BIGINT NOT NULL,
    "effective_year" INTEGER NOT NULL,
    "effective_month" INTEGER NOT NULL,
    "note" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "subscription_price_history_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "subscription_cycles" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "subscription_id" TEXT NOT NULL,
    "cycle_year" INTEGER NOT NULL,
    "cycle_month" INTEGER NOT NULL,
    "due_date_utc" TIMESTAMP(3) NOT NULL,
    "total_amount_paisa" BIGINT NOT NULL,
    "provider_paid" BOOLEAN NOT NULL DEFAULT false,
    "provider_paid_at_utc" TIMESTAMP(3),
    "provider_transaction_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "subscription_cycles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "subscription_cycle_members" (
    "id" TEXT NOT NULL,
    "user_id" TEXT NOT NULL,
    "cycle_id" TEXT NOT NULL,
    "member_id" TEXT NOT NULL,
    "is_me" BOOLEAN NOT NULL DEFAULT false,
    "person_id" TEXT,
    "share_paisa" BIGINT NOT NULL,
    "is_paid" BOOLEAN NOT NULL DEFAULT false,
    "paid_at_utc" TIMESTAMP(3),
    "account_id" TEXT,
    "linked_transaction_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "subscription_cycle_members_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "app_settings" (
    "user_id" TEXT NOT NULL,
    "onboarding_completed" BOOLEAN NOT NULL DEFAULT false,
    "theme_mode" TEXT NOT NULL DEFAULT 'dark',
    "date_format" TEXT NOT NULL DEFAULT 'dd MMM yyyy',
    "number_format" TEXT NOT NULL DEFAULT 'en_IN',
    "week_start_day" INTEGER NOT NULL DEFAULT 6,
    "last_used_account_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),
    "server_updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "app_settings_pkey" PRIMARY KEY ("user_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "refresh_tokens_token_hash_key" ON "refresh_tokens"("token_hash");

-- CreateIndex
CREATE INDEX "refresh_tokens_user_id_idx" ON "refresh_tokens"("user_id");

-- CreateIndex
CREATE INDEX "accounts_user_id_server_updated_at_idx" ON "accounts"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "accounts_user_id_deleted_at_sort_order_idx" ON "accounts"("user_id", "deleted_at", "sort_order");

-- CreateIndex
CREATE INDEX "categories_user_id_server_updated_at_idx" ON "categories"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "categories_user_id_deleted_at_type_sort_order_idx" ON "categories"("user_id", "deleted_at", "type", "sort_order");

-- CreateIndex
CREATE INDEX "transport_methods_user_id_server_updated_at_idx" ON "transport_methods"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "transport_locations_user_id_server_updated_at_idx" ON "transport_locations"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "people_user_id_server_updated_at_idx" ON "people"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "transactions_user_id_server_updated_at_idx" ON "transactions"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "transactions_user_id_deleted_at_date_time_utc_idx" ON "transactions"("user_id", "deleted_at", "date_time_utc" DESC);

-- CreateIndex
CREATE INDEX "transactions_user_id_deleted_at_account_id_date_time_utc_idx" ON "transactions"("user_id", "deleted_at", "account_id", "date_time_utc" DESC);

-- CreateIndex
CREATE INDEX "transactions_user_id_deleted_at_category_id_date_time_utc_idx" ON "transactions"("user_id", "deleted_at", "category_id", "date_time_utc" DESC);

-- CreateIndex
CREATE INDEX "transactions_user_id_related_transaction_id_idx" ON "transactions"("user_id", "related_transaction_id");

-- CreateIndex
CREATE INDEX "debt_entries_user_id_server_updated_at_idx" ON "debt_entries"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "debt_entries_user_id_deleted_at_person_id_date_time_utc_idx" ON "debt_entries"("user_id", "deleted_at", "person_id", "date_time_utc" DESC);

-- CreateIndex
CREATE INDEX "debt_entries_user_id_deleted_at_account_id_idx" ON "debt_entries"("user_id", "deleted_at", "account_id");

-- CreateIndex
CREATE INDEX "subscriptions_user_id_server_updated_at_idx" ON "subscriptions"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "subscription_members_user_id_server_updated_at_idx" ON "subscription_members"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "subscription_members_user_id_subscription_id_idx" ON "subscription_members"("user_id", "subscription_id");

-- CreateIndex
CREATE INDEX "subscription_price_history_user_id_server_updated_at_idx" ON "subscription_price_history"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "subscription_price_history_user_id_subscription_id_idx" ON "subscription_price_history"("user_id", "subscription_id");

-- CreateIndex
CREATE INDEX "subscription_cycles_user_id_server_updated_at_idx" ON "subscription_cycles"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "subscription_cycles_user_id_subscription_id_cycle_year_cycl_idx" ON "subscription_cycles"("user_id", "subscription_id", "cycle_year", "cycle_month");

-- CreateIndex
CREATE INDEX "subscription_cycle_members_user_id_server_updated_at_idx" ON "subscription_cycle_members"("user_id", "server_updated_at");

-- CreateIndex
CREATE INDEX "subscription_cycle_members_user_id_cycle_id_idx" ON "subscription_cycle_members"("user_id", "cycle_id");

-- CreateIndex
CREATE INDEX "app_settings_server_updated_at_idx" ON "app_settings"("server_updated_at");

-- AddForeignKey
ALTER TABLE "refresh_tokens" ADD CONSTRAINT "refresh_tokens_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "accounts" ADD CONSTRAINT "accounts_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "categories" ADD CONSTRAINT "categories_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transport_methods" ADD CONSTRAINT "transport_methods_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transport_locations" ADD CONSTRAINT "transport_locations_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "people" ADD CONSTRAINT "people_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "transactions" ADD CONSTRAINT "transactions_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "debt_entries" ADD CONSTRAINT "debt_entries_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "subscriptions" ADD CONSTRAINT "subscriptions_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "subscription_members" ADD CONSTRAINT "subscription_members_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "subscription_price_history" ADD CONSTRAINT "subscription_price_history_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "subscription_cycles" ADD CONSTRAINT "subscription_cycles_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "subscription_cycle_members" ADD CONSTRAINT "subscription_cycle_members_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "app_settings" ADD CONSTRAINT "app_settings_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;
