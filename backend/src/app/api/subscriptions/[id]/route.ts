import { prisma } from "@/lib/prisma";
import { corsPreflight } from "@/lib/json";
import { makeItemHandlers } from "@/lib/crud";
import { subscriptionSyncSchema } from "@/lib/sync";

const handlers = makeItemHandlers({
  getDelegate: () => prisma.subscription,
  updateSchema: subscriptionSyncSchema.partial().omit({ id: true, createdAt: true }),
});

export const OPTIONS = corsPreflight;
export const GET = handlers.GET;
export const PATCH = handlers.PATCH;
export const DELETE = handlers.DELETE;
