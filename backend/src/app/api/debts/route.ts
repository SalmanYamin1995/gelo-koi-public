import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeCollectionHandlers } from "@/lib/crud";
import { debtEntrySyncSchema } from "@/lib/sync";

const handlers = makeCollectionHandlers({
  getDelegate: () => prisma.debtEntry,
  createSchema: debtEntrySyncSchema,
  orderBy: [{ dateTimeUtc: "desc" }, { createdAt: "desc" }],
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const POST = handlers.POST;
