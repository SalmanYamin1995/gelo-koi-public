import { requireAuth } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";
import { pullSyncDelta } from "@/lib/sync";

export async function OPTIONS() {
  return corsPreflight();
}

export async function GET(request: Request) {
  const auth = await requireAuth(request);
  if (!auth) {
    return jsonError("Unauthorized", 401);
  }

  try {
    const { searchParams } = new URL(request.url);
    const sinceParam = searchParams.get("since");
    let sinceDate: Date | null = null;

    if (sinceParam) {
      const parsed = new Date(sinceParam);
      if (Number.isNaN(parsed.getTime())) {
        return jsonError("Invalid 'since' ISO timestamp", 400);
      }
      sinceDate = parsed;
    }

    const result = await pullSyncDelta(auth.userId, sinceDate);
    return jsonOk(result);
  } catch (err) {
    console.error("[GET /api/sync/pull]", err);
    return jsonError("Sync pull failed", 500);
  }
}
