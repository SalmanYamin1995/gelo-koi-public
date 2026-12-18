import { prisma } from "@/lib/prisma";
import {
  CURRENT_API_VERSION,
  MIN_SUPPORTED_API_VERSION,
  versionResponseHeaders,
} from "@/lib/api-version";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";

export async function OPTIONS() {
  return corsPreflight();
}

export async function GET() {
  try {
    await prisma.$queryRaw`SELECT 1`;
    return jsonOk(
      {
        status: "ok",
        service: "gelo-koi-backend",
        database: "connected",
        apiVersion: CURRENT_API_VERSION,
        minApiVersion: MIN_SUPPORTED_API_VERSION,
        serverTime: new Date().toISOString(),
      },
      200,
      versionResponseHeaders(CURRENT_API_VERSION)
    );
  } catch (err) {
    return jsonError(
      "Database unreachable",
      503,
      err instanceof Error ? err.message : String(err)
    );
  }
}
