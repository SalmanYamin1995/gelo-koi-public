import { z } from "zod";
import {
  issueTokenPair,
  revokeRefreshToken,
  verifyRefreshToken,
} from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";

const refreshSchema = z.object({
  refreshToken: z.string().min(1),
});

export async function OPTIONS() {
  return corsPreflight();
}

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const parsed = refreshSchema.safeParse(body);
    if (!parsed.success) {
      return jsonError("refreshToken is required", 400);
    }

    const authUser = await verifyRefreshToken(parsed.data.refreshToken);
    if (!authUser) {
      return jsonError("Invalid or expired refresh token", 401);
    }

    // Rotate refresh token
    await revokeRefreshToken(parsed.data.refreshToken);
    const tokens = await issueTokenPair(authUser);
    return jsonOk(tokens);
  } catch (err) {
    console.error("[POST /api/auth/refresh]", err);
    return jsonError("Failed to refresh token", 500);
  }
}
