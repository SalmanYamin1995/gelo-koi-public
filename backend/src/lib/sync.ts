import { z } from "zod";
import { prisma } from "./prisma";

/**
 * Accepts ISO-8601 date strings or Unix epoch milliseconds (Drift's default toJson format).
 */
const zDate = z
  .union([z.string().min(1), z.number().finite()])
  .transform((val) => new Date(val))
  .refine((d) => !Number.isNaN(d.getTime()), { message: "Invalid timestamp" });

const zNullableDate = zDate.nullable().optional().transform((v) => v ?? null);

const zBigInt = z
  .union([z.number().int(), z.string().regex(/^-?\d+$/), z.bigint()])
  .transform((v) => BigInt(v));

const baseSyncFields = {
  id: z.string().min(1).max(128),
  createdAt: zDate,
  updatedAt: zDate,
  deletedAt: zNullableDate,
};

export const accountSyncSchema = z.object({
  ...baseSyncFields,
  name: z.string().min(1),
  type: z.enum(["cash", "mobile_banking", "bank", "other"]),
  initialBalancePaisa: zBigInt.default(BigInt(0)),
  icon: z.string().default("wallet"),
  colorHex: zBigInt.default(BigInt(0xff0d9488)),
  sortOrder: z.number().int().default(0),
  isArchived: z.boolean().default(false),
});

export const categorySyncSchema = z.object({
  ...baseSyncFields,
  name: z.string().min(1),
  type: z.enum(["expense", "income"]),
  icon: z.string().default("category"),
  colorHex: zBigInt.default(BigInt(0xff2563eb)),
  sortOrder: z.number().int().default(0),
  isSystem: z.boolean().default(false),
  systemKey: z.string().nullable().optional().transform((v) => v ?? null),
  isArchived: z.boolean().default(false),
});

export const transportMethodSyncSchema = z.object({
  ...baseSyncFields,
  name: z.string().min(1),
  icon: z.string().default("directions_bus"),
  sortOrder: z.number().int().default(0),
  isArchived: z.boolean().default(false),
});

export const transportLocationSyncSchema = z.object({
  ...baseSyncFields,
  name: z.string().min(1),
  sortOrder: z.number().int().default(0),
  isArchived: z.boolean().default(false),
});

export const personSyncSchema = z.object({
  ...baseSyncFields,
  name: z.string().min(1),
  phone: z.string().nullable().optional().transform((v) => v ?? null),
  note: z.string().nullable().optional().transform((v) => v ?? null),
  isArchived: z.boolean().default(false),
});

export const transactionSyncSchema = z.object({
  ...baseSyncFields,
  type: z.enum(["expense", "income", "transfer"]),
  amountPaisa: zBigInt,
  feePaisa: zBigInt.default(BigInt(0)),
  accountId: z.string().min(1),
  toAccountId: z.string().nullable().optional().transform((v) => v ?? null),
  categoryId: z.string().nullable().optional().transform((v) => v ?? null),
  description: z.string().default(""),
  dateTimeUtc: zDate,
  isAdjustment: z.boolean().default(false),
  relatedTransactionId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
  subscriptionCycleId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
  transportFromLocationId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
  transportToLocationId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
  transportMethodId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
});

export const debtEntrySyncSchema = z.object({
  ...baseSyncFields,
  personId: z.string().min(1),
  accountId: z.string().min(1),
  type: z.enum(["lent", "collected", "borrowed", "repaid"]),
  amountPaisa: zBigInt,
  dateTimeUtc: zDate,
  dueDateUtc: zNullableDate,
  reminderEnabled: z.boolean().default(false),
  affectsBalance: z.boolean().default(true),
  note: z.string().nullable().optional().transform((v) => v ?? null),
});

export const subscriptionSyncSchema = z.object({
  ...baseSyncFields,
  name: z.string().min(1),
  icon: z.string().default("subscriptions"),
  colorHex: zBigInt.default(BigInt(0xff7c3aed)),
  totalAmountPaisa: zBigInt,
  startYear: z.number().int(),
  startMonth: z.number().int().min(1).max(12),
  billingDay: z.number().int().min(1).max(31),
  ownerType: z.enum(["me", "person"]),
  ownerPersonId: z.string().nullable().optional().transform((v) => v ?? null),
  defaultAccountId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
  status: z.enum(["active", "paused", "cancelled"]).default("active"),
  endDateUtc: zNullableDate,
  note: z.string().nullable().optional().transform((v) => v ?? null),
  reminderDaysBefore: z.number().int().default(2),
  reminderEnabled: z.boolean().default(true),
});

export const subscriptionMemberSyncSchema = z.object({
  ...baseSyncFields,
  subscriptionId: z.string().min(1),
  isMe: z.boolean().default(false),
  personId: z.string().nullable().optional().transform((v) => v ?? null),
  sharePaisa: zBigInt,
  splitMode: z.enum(["equal", "custom"]).default("equal"),
});

export const subscriptionPriceHistorySyncSchema = z.object({
  ...baseSyncFields,
  subscriptionId: z.string().min(1),
  amountPaisa: zBigInt,
  effectiveYear: z.number().int(),
  effectiveMonth: z.number().int().min(1).max(12),
  note: z.string().nullable().optional().transform((v) => v ?? null),
});

export const subscriptionCycleSyncSchema = z.object({
  ...baseSyncFields,
  subscriptionId: z.string().min(1),
  cycleYear: z.number().int(),
  cycleMonth: z.number().int().min(1).max(12),
  dueDateUtc: zDate,
  totalAmountPaisa: zBigInt,
  providerPaid: z.boolean().default(false),
  providerPaidAtUtc: zNullableDate,
  providerTransactionId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
});

export const subscriptionCycleMemberSyncSchema = z.object({
  ...baseSyncFields,
  cycleId: z.string().min(1),
  memberId: z.string().min(1),
  isMe: z.boolean().default(false),
  personId: z.string().nullable().optional().transform((v) => v ?? null),
  sharePaisa: zBigInt,
  isPaid: z.boolean().default(false),
  paidAtUtc: zNullableDate,
  accountId: z.string().nullable().optional().transform((v) => v ?? null),
  linkedTransactionId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
});

export const appSettingSyncSchema = z.object({
  id: z.string().optional(),
  onboardingCompleted: z.boolean().default(false),
  themeMode: z.enum(["system", "light", "dark"]).default("dark"),
  dateFormat: z.string().default("dd MMM yyyy"),
  numberFormat: z.string().default("en_IN"),
  weekStartDay: z.number().int().min(1).max(7).default(6),
  lastUsedAccountId: z
    .string()
    .nullable()
    .optional()
    .transform((v) => v ?? null),
  createdAt: zDate,
  updatedAt: zDate,
  deletedAt: zNullableDate,
});

export const syncPushSchema = z.object({
  accounts: z.array(accountSyncSchema).optional().default([]),
  categories: z.array(categorySyncSchema).optional().default([]),
  transportMethods: z.array(transportMethodSyncSchema).optional().default([]),
  transportLocations: z
    .array(transportLocationSyncSchema)
    .optional()
    .default([]),
  people: z.array(personSyncSchema).optional().default([]),
  transactions: z.array(transactionSyncSchema).optional().default([]),
  debtEntries: z.array(debtEntrySyncSchema).optional().default([]),
  subscriptions: z.array(subscriptionSyncSchema).optional().default([]),
  subscriptionMembers: z
    .array(subscriptionMemberSyncSchema)
    .optional()
    .default([]),
  subscriptionPriceHistory: z
    .array(subscriptionPriceHistorySyncSchema)
    .optional()
    .default([]),
  subscriptionCycles: z
    .array(subscriptionCycleSyncSchema)
    .optional()
    .default([]),
  subscriptionCycleMembers: z
    .array(subscriptionCycleMemberSyncSchema)
    .optional()
    .default([]),
  appSettings: appSettingSyncSchema.nullable().optional(),
});

export type SyncPushPayload = z.infer<typeof syncPushSchema>;

export interface SyncPushResult {
  accepted: number;
  skippedStale: number;
  serverTime: string;
}

const QUERY_CHUNK_SIZE = 500;
const UPDATE_CONCURRENCY = 15;

/**
 * Applies a batch of client mutations using Last-Write-Wins (by updatedAt)
 * inside a single PostgreSQL transaction, strictly scoped to userId.
 */
export async function applySyncPush(
  userId: string,
  payload: SyncPushPayload
): Promise<SyncPushResult> {
  const serverNow = new Date();
  let accepted = 0;
  let skippedStale = 0;

  await prisma.$transaction(
    async (tx) => {
      const upsertLww = async <T extends { id: string; updatedAt: Date }>(
        // eslint-disable-next-line @typescript-eslint/no-explicit-any
        delegate: any,
        items: T[]
      ) => {
        if (items.length === 0) return;

        // Deduplicate by id within the same payload, keeping the latest updatedAt
        const byId = new Map<string, T>();
        for (const item of items) {
          const prev = byId.get(item.id);
          if (!prev || item.updatedAt.getTime() >= prev.updatedAt.getTime()) {
            byId.set(item.id, item);
          } else {
            skippedStale++;
          }
        }
        const deduped = Array.from(byId.values());

        // Fetch existing rows in batched queries instead of one findUnique per item
        const existingById = new Map<
          string,
          { userId: string; updatedAt: Date }
        >();
        const ids = deduped.map((item) => item.id);
        for (let i = 0; i < ids.length; i += QUERY_CHUNK_SIZE) {
          const chunkIds = ids.slice(i, i + QUERY_CHUNK_SIZE);
          const existingRows: Array<{
            id: string;
            userId: string;
            updatedAt: Date;
          }> = await delegate.findMany({
            where: { id: { in: chunkIds } },
            select: { id: true, userId: true, updatedAt: true },
          });
          for (const row of existingRows) {
            existingById.set(row.id, {
              userId: row.userId,
              updatedAt: row.updatedAt,
            });
          }
        }

        const toCreate: Array<T & { userId: string; serverUpdatedAt: Date }> =
          [];
        const toUpdate: T[] = [];

        for (const item of deduped) {
          const existing = existingById.get(item.id);
          if (existing) {
            // Never allow cross-user overwrites on colliding UUIDs
            if (existing.userId !== userId) {
              skippedStale++;
              continue;
            }
            // Last-Write-Wins: skip if server already has a newer version
            if (existing.updatedAt.getTime() > item.updatedAt.getTime()) {
              skippedStale++;
              continue;
            }
            toUpdate.push(item);
          } else {
            toCreate.push({
              ...item,
              userId,
              serverUpdatedAt: serverNow,
            });
          }
        }

        // Batch insert all new rows
        for (let i = 0; i < toCreate.length; i += QUERY_CHUNK_SIZE) {
          const chunk = toCreate.slice(i, i + QUERY_CHUNK_SIZE);
          const result = await delegate.createMany({
            data: chunk,
            skipDuplicates: true,
          });
          accepted += result.count;
          skippedStale += chunk.length - result.count;
        }

        // Apply updates in bounded concurrent chunks
        for (let i = 0; i < toUpdate.length; i += UPDATE_CONCURRENCY) {
          const chunk = toUpdate.slice(i, i + UPDATE_CONCURRENCY);
          await Promise.all(
            chunk.map((item) =>
              delegate.update({
                where: { id: item.id },
                data: {
                  ...item,
                  userId,
                  serverUpdatedAt: serverNow,
                },
              })
            )
          );
          accepted += chunk.length;
        }
      };

      // Apply in dependency order
      await upsertLww(tx.account, payload.accounts);
      await upsertLww(tx.category, payload.categories);
      await upsertLww(tx.transportMethod, payload.transportMethods);
      await upsertLww(tx.transportLocation, payload.transportLocations);
      await upsertLww(tx.person, payload.people);
      await upsertLww(tx.transaction, payload.transactions);
      await upsertLww(tx.debtEntry, payload.debtEntries);
      await upsertLww(tx.subscription, payload.subscriptions);
      await upsertLww(tx.subscriptionMember, payload.subscriptionMembers);
      await upsertLww(
        tx.subscriptionPriceHistory,
        payload.subscriptionPriceHistory
      );
      await upsertLww(tx.subscriptionCycle, payload.subscriptionCycles);
      await upsertLww(
        tx.subscriptionCycleMember,
        payload.subscriptionCycleMembers
      );

      if (payload.appSettings) {
        const s = payload.appSettings;
        const existing = await tx.appSetting.findUnique({
          where: { userId },
          select: { updatedAt: true },
        });
        if (existing && existing.updatedAt.getTime() > s.updatedAt.getTime()) {
          skippedStale++;
        } else {
          await tx.appSetting.upsert({
            where: { userId },
            create: {
              userId,
              onboardingCompleted: s.onboardingCompleted,
              themeMode: s.themeMode,
              dateFormat: s.dateFormat,
              numberFormat: s.numberFormat,
              weekStartDay: s.weekStartDay,
              lastUsedAccountId: s.lastUsedAccountId,
              createdAt: s.createdAt,
              updatedAt: s.updatedAt,
              deletedAt: s.deletedAt,
              serverUpdatedAt: serverNow,
            },
            update: {
              onboardingCompleted: s.onboardingCompleted,
              themeMode: s.themeMode,
              dateFormat: s.dateFormat,
              numberFormat: s.numberFormat,
              weekStartDay: s.weekStartDay,
              lastUsedAccountId: s.lastUsedAccountId,
              updatedAt: s.updatedAt,
              deletedAt: s.deletedAt,
              serverUpdatedAt: serverNow,
            },
          });
          accepted++;
        }
      }
    },
    {
      maxWait: 10_000,
      timeout: 30_000,
    }
  );

  return {
    accepted,
    skippedStale,
    serverTime: serverNow.toISOString(),
  };
}

/**
 * Pulls all records for userId modified on the server strictly after `since`
 * (or the full snapshot if `since` is omitted).
 */
export async function pullSyncDelta(userId: string, since?: Date | null) {
  const serverNow = new Date();
  const where = since
    ? { userId, serverUpdatedAt: { gt: since } }
    : { userId };

  const [
    accounts,
    categories,
    transportMethods,
    transportLocations,
    people,
    transactions,
    debtEntries,
    subscriptions,
    subscriptionMembers,
    subscriptionPriceHistory,
    subscriptionCycles,
    subscriptionCycleMembers,
    appSetting,
  ] = await Promise.all([
    prisma.account.findMany({ where }),
    prisma.category.findMany({ where }),
    prisma.transportMethod.findMany({ where }),
    prisma.transportLocation.findMany({ where }),
    prisma.person.findMany({ where }),
    prisma.transaction.findMany({ where }),
    prisma.debtEntry.findMany({ where }),
    prisma.subscription.findMany({ where }),
    prisma.subscriptionMember.findMany({ where }),
    prisma.subscriptionPriceHistory.findMany({ where }),
    prisma.subscriptionCycle.findMany({ where }),
    prisma.subscriptionCycleMember.findMany({ where }),
    prisma.appSetting.findFirst({ where }),
  ]);

  return {
    serverTime: serverNow.toISOString(),
    changes: {
      accounts,
      categories,
      transportMethods,
      transportLocations,
      people,
      transactions,
      debtEntries,
      subscriptions,
      subscriptionMembers,
      subscriptionPriceHistory,
      subscriptionCycles,
      subscriptionCycleMembers,
      appSettings: appSetting
        ? {
            id: "default",
            onboardingCompleted: appSetting.onboardingCompleted,
            themeMode: appSetting.themeMode,
            dateFormat: appSetting.dateFormat,
            numberFormat: appSetting.numberFormat,
            weekStartDay: appSetting.weekStartDay,
            lastUsedAccountId: appSetting.lastUsedAccountId,
            createdAt: appSetting.createdAt,
            updatedAt: appSetting.updatedAt,
            deletedAt: appSetting.deletedAt,
          }
        : null,
    },
  };
}
