import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeCollectionHandlers } from "@/lib/crud";
import { personSyncSchema } from "@/lib/sync";

const handlers = makeCollectionHandlers({
  getDelegate: () => prisma.person,
  createSchema: personSyncSchema,
  orderBy: { name: "asc" },
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const POST = handlers.POST;
