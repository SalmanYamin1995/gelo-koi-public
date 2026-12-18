import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeCollectionHandlers } from "@/lib/crud";
import { accountSyncSchema } from "@/lib/sync";

const handlers = makeCollectionHandlers({
  getDelegate: () => prisma.account,
  createSchema: accountSyncSchema,
  orderBy: [{ sortOrder: "asc" }, { createdAt: "asc" }],
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const POST = handlers.POST;
