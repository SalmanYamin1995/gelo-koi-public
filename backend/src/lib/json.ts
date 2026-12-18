import { NextResponse } from "next/server";
import {
  API_VERSION_HEADER,
  APP_VERSION_HEADER,
  LATEST_API_VERSION_HEADER,
  MIN_API_VERSION_HEADER,
} from "./api-version";

/**
 * Recursively converts BigInt values to JSON numbers and Date values to UTC ISO strings
 * so Prisma models serialize cleanly for Flutter/JSON clients.
 */
export function serializeForJson<T>(data: T): unknown {
  if (data === null || data === undefined) return data;
  if (typeof data === "bigint") return Number(data);
  if (data instanceof Date) return data.toISOString();
  if (Array.isArray(data)) return data.map(serializeForJson);
  if (typeof data === "object") {
    const out: Record<string, unknown> = {};
    for (const [k, v] of Object.entries(data as Record<string, unknown>)) {
      out[k] = serializeForJson(v);
    }
    return out;
  }
  return data;
}

export const CORS_HEADERS: Record<string, string> = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET,POST,PATCH,PUT,DELETE,OPTIONS",
  "Access-Control-Allow-Headers": `Content-Type, Authorization, ${API_VERSION_HEADER}, ${APP_VERSION_HEADER}`,
  "Access-Control-Expose-Headers": `${API_VERSION_HEADER}, ${MIN_API_VERSION_HEADER}, ${LATEST_API_VERSION_HEADER}`,
};

export function jsonOk(
  data: unknown,
  status = 200,
  extraHeaders?: Record<string, string>
) {
  return NextResponse.json(serializeForJson(data), {
    status,
    headers: { ...CORS_HEADERS, ...extraHeaders },
  });
}

export function jsonError(
  message: string,
  status = 400,
  details?: unknown,
  extraHeaders?: Record<string, string>
) {
  return NextResponse.json(
    {
      error: message,
      ...(details !== undefined ? { details } : {}),
    },
    { status, headers: { ...CORS_HEADERS, ...extraHeaders } }
  );
}

export function corsPreflight() {
  return new NextResponse(null, { status: 204, headers: CORS_HEADERS });
}
