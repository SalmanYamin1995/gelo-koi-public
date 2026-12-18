import { requireAuth } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";
import { applySyncPush, syncPushSchema } from "@/lib/sync";

export async function OPTIONS() {
  return corsPreflight();
}

export async function POST(request: Request) {
  const auth = await requireAuth(request);
  if (!auth) {
    return jsonError("Unauthorized", 401);
  }

  try {
    const body = await request.json();
    const parsed = syncPushSchema.safeParse(body);
    if (!parsed.success) {
      return jsonError("Invalid sync push payload", 400, parsed.error.flatten());
    }

    const result = await applySyncPush(auth.userId, parsed.data);
    return jsonOk(result);
  } catch (err) {
    console.error("[POST /api/sync/push]", err);
    return jsonError("Sync push failed", 500);
  }
}
