import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";
import {
  validateApiVersion,
  versionResponseHeaders,
} from "@/lib/api-version";
import { CORS_HEADERS } from "@/lib/json";

/**
 * Validates X-API-Version on all /api/* requests (except CORS preflight and /api/health)
 * and attaches negotiated version headers to every API response.
 */
export function proxy(request: NextRequest) {
  // Always allow CORS preflight and health checks through.
  if (
    request.method === "OPTIONS" ||
    request.nextUrl.pathname === "/api/health"
  ) {
    return NextResponse.next();
  }

  const validation = validateApiVersion(request, CORS_HEADERS);
  if (!validation.ok) {
    return validation.response;
  }

  const response = NextResponse.next();
  const headers = versionResponseHeaders(validation.info.apiVersion);
  for (const [key, value] of Object.entries(headers)) {
    response.headers.set(key, value);
  }
  return response;
}

export const config = {
  matcher: "/api/:path*",
};
