import crypto from "node:crypto";
import { z } from "zod";
import { requireAuth } from "./auth";
import { jsonError, jsonOk } from "./json";

/**
 * Helper to create standard list (GET) and create (POST) handlers for a user-scoped Prisma model.
 */
export function makeCollectionHandlers<TSchema extends z.ZodTypeAny>(options: {
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  getDelegate: () => any;
  createSchema: TSchema;
  orderBy?: Record<string, "asc" | "desc"> | Array<Record<string, "asc" | "desc">>;
}) {
  async function GET(request: Request) {
    const auth = await requireAuth(request);
    if (!auth) return jsonError("Unauthorized", 401);

    const { searchParams } = new URL(request.url);
    const includeDeleted = searchParams.get("includeDeleted") === "true";

    const items = await options.getDelegate().findMany({
      where: {
        userId: auth.userId,
        ...(includeDeleted ? {} : { deletedAt: null }),
      },
      orderBy: options.orderBy ?? { createdAt: "desc" },
    });

    return jsonOk({ items });
  }

  async function POST(request: Request) {
    const auth = await requireAuth(request);
    if (!auth) return jsonError("Unauthorized", 401);

    try {
      const body = await request.json();
      const now = new Date();
      const hydrated = {
        id: typeof body?.id === "string" && body.id ? body.id : crypto.randomUUID(),
        createdAt: body?.createdAt ?? now.toISOString(),
        updatedAt: body?.updatedAt ?? now.toISOString(),
        deletedAt: body?.deletedAt ?? null,
        ...body,
      };
      const parsed = options.createSchema.safeParse(hydrated);
      if (!parsed.success) {
        return jsonError("Validation failed", 400, parsed.error.flatten());
      }

      const data = parsed.data as Record<string, unknown>;
      const delegate = options.getDelegate();
      const existing = await delegate.findUnique({
        where: { id: data.id },
        select: { userId: true },
      });
      if (existing && existing.userId !== auth.userId) {
        return jsonError("Conflict", 409);
      }

      const created = existing
        ? await delegate.update({
            where: { id: data.id, userId: auth.userId },
            data: {
              ...data,
              serverUpdatedAt: now,
            },
          })
        : await delegate.create({
            data: {
              ...data,
              userId: auth.userId,
              serverUpdatedAt: now,
            },
          });

      return jsonOk({ item: created }, 201);
    } catch (err) {
      if ((err as { code?: string })?.code === "P2002") {
        return jsonError("Conflict", 409);
      }
      console.error("[POST collection]", err);
      return jsonError("Failed to save item", 500);
    }
  }

  return { GET, POST };
}

/**
 * Helper to create standard item GET, PATCH, and soft-DELETE handlers for a user-scoped Prisma model.
 */
export function makeItemHandlers<TUpdateSchema extends z.ZodTypeAny>(options: {
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  getDelegate: () => any;
  updateSchema: TUpdateSchema;
}) {
  type RouteContext = { params: Promise<{ id: string }> };

  async function GET(request: Request, context: RouteContext) {
    const auth = await requireAuth(request);
    if (!auth) return jsonError("Unauthorized", 401);

    const { id } = await context.params;
    const item = await options.getDelegate().findFirst({
      where: { id, userId: auth.userId },
    });
    if (!item) return jsonError("Not found", 404);
    return jsonOk({ item });
  }

  async function PATCH(request: Request, context: RouteContext) {
    const auth = await requireAuth(request);
    if (!auth) return jsonError("Unauthorized", 401);

    const { id } = await context.params;
    const existing = await options.getDelegate().findFirst({
      where: { id, userId: auth.userId },
    });
    if (!existing) return jsonError("Not found", 404);

    try {
      const body = await request.json();
      const parsed = options.updateSchema.safeParse(body);
      if (!parsed.success) {
        return jsonError("Validation failed", 400, parsed.error.flatten());
      }

      const now = new Date();
      const updated = await options.getDelegate().update({
        where: { id, userId: auth.userId },
        data: {
          ...(parsed.data as Record<string, unknown>),
          updatedAt: now,
          serverUpdatedAt: now,
        },
      });

      return jsonOk({ item: updated });
    } catch (err) {
      console.error("[PATCH item]", err);
      return jsonError("Failed to update item", 500);
    }
  }

  async function DELETE(request: Request, context: RouteContext) {
    const auth = await requireAuth(request);
    if (!auth) return jsonError("Unauthorized", 401);

    const { id } = await context.params;
    const existing = await options.getDelegate().findFirst({
      where: { id, userId: auth.userId },
    });
    if (!existing) return jsonError("Not found", 404);

    const now = new Date();
    const deleted = await options.getDelegate().update({
      where: { id, userId: auth.userId },
      data: {
        deletedAt: now,
        updatedAt: now,
        serverUpdatedAt: now,
      },
    });

    return jsonOk({ item: deleted });
  }

  return { GET, PATCH, DELETE };
}
