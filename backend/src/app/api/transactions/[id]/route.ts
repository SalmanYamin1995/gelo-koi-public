import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeItemHandlers } from "@/lib/crud";
import { transactionSyncSchema } from "@/lib/sync";

const handlers = makeItemHandlers({
  getDelegate: () => prisma.transaction,
  updateSchema: transactionSyncSchema.partial().omit({ id: true, createdAt: true }),
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const PATCH = handlers.PATCH;
export const DELETE = handlers.DELETE;
