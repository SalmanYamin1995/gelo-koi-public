import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeCollectionHandlers } from "@/lib/crud";
import { transactionSyncSchema } from "@/lib/sync";

const handlers = makeCollectionHandlers({
  getDelegate: () => prisma.transaction,
  createSchema: transactionSyncSchema,
  orderBy: [{ dateTimeUtc: "desc" }, { createdAt: "desc" }],
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const POST = handlers.POST;
