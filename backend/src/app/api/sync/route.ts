import { z } from "zod";
import { getClientVersion } from "@/lib/api-version";
import { requireAuth } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";
import { applySyncPush, pullSyncDelta, syncPushSchema } from "@/lib/sync";

const combinedSyncSchema = z.object({
  since: z.string().datetime().nullable().optional(),
  push: syncPushSchema.optional(),
});

export async function OPTIONS() {
  return corsPreflight();
}

export async function POST(request: Request) {
  const auth = await requireAuth(request);
  if (!auth) {
    return jsonError("Unauthorized", 401);
  }

  const clientVersion = getClientVersion(request);

  try {
    const body = await request.json();
    const parsed = combinedSyncSchema.safeParse(body);
    if (!parsed.success) {
      return jsonError("Invalid sync payload", 400, parsed.error.flatten());
    }

    const { since, push } = parsed.data;
    const sinceDate = since ? new Date(since) : null;

    // Pull server changes BEFORE applying push (or pull after so client gets latest)
    // Pulling after push with `sinceDate` returns all server updates since last sync;
    // client merges with LWW so echoed rows are idempotent.
    const pushResult = push
      ? await applySyncPush(auth.userId, push)
      : { accepted: 0, skippedStale: 0, serverTime: new Date().toISOString() };

    const pullResult = await pullSyncDelta(auth.userId, sinceDate);

    // Future breaking changes can branch on `clientVersion.apiVersion` here
    // (e.g. `if (clientVersion.apiVersion < 2) { ... }` to transform responses for v1 clients).
    return jsonOk({
      apiVersion: clientVersion.apiVersion,
      pushResult,
      serverTime: pullResult.serverTime,
      changes: pullResult.changes,
    });
  } catch (err) {
    console.error("[POST /api/sync]", err);
    return jsonError("Sync failed", 500);
  }
}
