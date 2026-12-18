import { NextResponse } from "next/server";

export const API_VERSION_HEADER = "X-API-Version";
export const APP_VERSION_HEADER = "X-App-Version";
export const MIN_API_VERSION_HEADER = "X-Min-API-Version";
export const LATEST_API_VERSION_HEADER = "X-Latest-API-Version";

/**
 * Legacy clients that shipped before version headers were added are treated as v1.
 */
export const DEFAULT_LEGACY_API_VERSION = 1;

/**
 * Increment CURRENT_API_VERSION only when introducing a breaking API/sync contract change.
 * The server supports only the current version (N) and the version immediately before it (N - 1);
 * older clients automatically receive HTTP 426 Upgrade Required.
 */
export const CURRENT_API_VERSION = 1;
export const MIN_SUPPORTED_API_VERSION = Math.max(1, CURRENT_API_VERSION - 1);

export interface ClientVersionInfo {
  /** Effective integer API protocol version requested by the client. */
  apiVersion: number;
  /** Raw X-API-Version header value, if provided. */
  rawApiVersion: string | null;
  /** Optional app version string from X-App-Version (e.g. "1.0.0+1"). */
  appVersion: string | null;
  /** True when the client omitted X-API-Version and fell back to v1. */
  isLegacyDefault: boolean;
}

export type ParseClientVersionResult =
  | { ok: true; info: ClientVersionInfo }
  | { ok: false; error: string };

/**
 * Parses X-API-Version (accepts "1" or "v1") and X-App-Version from a request.
 * Missing X-API-Version defaults to DEFAULT_LEGACY_API_VERSION for backward compatibility.
 */
export function parseClientVersion(request: Request): ParseClientVersionResult {
  const rawApi = request.headers.get(API_VERSION_HEADER)?.trim() ?? null;
  const rawApp = request.headers.get(APP_VERSION_HEADER)?.trim() || null;

  if (!rawApi) {
    return {
      ok: true,
      info: {
        apiVersion: DEFAULT_LEGACY_API_VERSION,
        rawApiVersion: null,
        appVersion: rawApp,
        isLegacyDefault: true,
      },
    };
  }

  const match = /^v?(\d+)$/i.exec(rawApi);
  if (!match) {
    return {
      ok: false,
      error: `Invalid ${API_VERSION_HEADER} header "${rawApi}". Expected a positive integer (e.g. "1").`,
    };
  }

  const parsed = Number.parseInt(match[1], 10);
  if (!Number.isSafeInteger(parsed) || parsed < 1) {
    return {
      ok: false,
      error: `Invalid ${API_VERSION_HEADER} header "${rawApi}". Version must be >= 1.`,
    };
  }

  return {
    ok: true,
    info: {
      apiVersion: parsed,
      rawApiVersion: rawApi,
      appVersion: rawApp,
      isLegacyDefault: false,
    },
  };
}

/**
 * Returns the negotiated client version inside a route handler.
 * Assumes proxy.ts has already rejected invalid or unsupported versions,
 * and falls back to DEFAULT_LEGACY_API_VERSION if called directly.
 */
export function getClientVersion(request: Request): ClientVersionInfo {
  const result = parseClientVersion(request);
  if (result.ok) {
    return result.info;
  }
  return {
    apiVersion: DEFAULT_LEGACY_API_VERSION,
    rawApiVersion: null,
    appVersion: null,
    isLegacyDefault: true,
  };
}

export function versionResponseHeaders(
  negotiatedApiVersion: number = CURRENT_API_VERSION
): Record<string, string> {
  return {
    [API_VERSION_HEADER]: String(negotiatedApiVersion),
    [MIN_API_VERSION_HEADER]: String(MIN_SUPPORTED_API_VERSION),
    [LATEST_API_VERSION_HEADER]: String(CURRENT_API_VERSION),
  };
}

export function validateApiVersion(
  request: Request,
  corsHeaders: Record<string, string>
): { ok: true; info: ClientVersionInfo } | { ok: false; response: NextResponse } {
  const parsed = parseClientVersion(request);
  if (!parsed.ok) {
    return {
      ok: false,
      response: NextResponse.json(
        {
          error: parsed.error,
          code: "INVALID_API_VERSION",
          minApiVersion: MIN_SUPPORTED_API_VERSION,
          currentApiVersion: CURRENT_API_VERSION,
        },
        {
          status: 400,
          headers: {
            ...corsHeaders,
            ...versionResponseHeaders(CURRENT_API_VERSION),
          },
        }
      ),
    };
  }

  const { info } = parsed;

  if (info.apiVersion < MIN_SUPPORTED_API_VERSION) {
    return {
      ok: false,
      response: NextResponse.json(
        {
          error: `This version of Gelo Koi is no longer supported. Please update the app.`,
          code: "UPGRADE_REQUIRED",
          clientApiVersion: info.apiVersion,
          minApiVersion: MIN_SUPPORTED_API_VERSION,
          currentApiVersion: CURRENT_API_VERSION,
        },
        {
          status: 426,
          headers: {
            ...corsHeaders,
            ...versionResponseHeaders(CURRENT_API_VERSION),
          },
        }
      ),
    };
  }

  if (info.apiVersion > CURRENT_API_VERSION) {
    return {
      ok: false,
      response: NextResponse.json(
        {
          error: `API version ${info.apiVersion} is newer than this server supports (max: ${CURRENT_API_VERSION}).`,
          code: "UNSUPPORTED_API_VERSION",
          clientApiVersion: info.apiVersion,
          minApiVersion: MIN_SUPPORTED_API_VERSION,
          currentApiVersion: CURRENT_API_VERSION,
        },
        {
          status: 400,
          headers: {
            ...corsHeaders,
            ...versionResponseHeaders(CURRENT_API_VERSION),
          },
        }
      ),
    };
  }

  return { ok: true, info };
}
