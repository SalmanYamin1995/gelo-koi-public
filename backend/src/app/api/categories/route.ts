import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeCollectionHandlers } from "@/lib/crud";
import { categorySyncSchema } from "@/lib/sync";

const handlers = makeCollectionHandlers({
  getDelegate: () => prisma.category,
  createSchema: categorySyncSchema,
  orderBy: [{ sortOrder: "asc" }, { createdAt: "asc" }],
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const POST = handlers.POST;
