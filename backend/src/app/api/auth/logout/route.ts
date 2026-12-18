import { z } from "zod";
import { revokeRefreshToken } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";

const logoutSchema = z.object({
  refreshToken: z.string().min(1),
});

export async function OPTIONS() {
  return corsPreflight();
}

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const parsed = logoutSchema.safeParse(body);
    if (!parsed.success) {
      return jsonError("refreshToken is required", 400);
    }

    await revokeRefreshToken(parsed.data.refreshToken);
    return jsonOk({ ok: true });
  } catch (err) {
    console.error("[POST /api/auth/logout]", err);
    return jsonError("Failed to log out", 500);
  }
}
