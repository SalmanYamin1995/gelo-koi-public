import { prisma } from "@/lib/prisma";
import { requireAuth } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";
import { appSettingSyncSchema } from "@/lib/sync";

export const OPTIONS = corsPreflight;

export async function GET(request: Request) {
  const auth = await requireAuth(request);
  if (!auth) return jsonError("Unauthorized", 401);

  const setting = await prisma.appSetting.findUnique({
    where: { userId: auth.userId },
  });

  return jsonOk({ settings: setting });
}

export async function PATCH(request: Request) {
  const auth = await requireAuth(request);
  if (!auth) return jsonError("Unauthorized", 401);

  try {
    const body = await request.json();
    const now = new Date();
    const parsed = appSettingSyncSchema
      .partial()
      .safeParse(body);
    if (!parsed.success) {
      return jsonError("Invalid settings payload", 400, parsed.error.flatten());
    }

    const d = parsed.data;
    const saved = await prisma.appSetting.upsert({
      where: { userId: auth.userId },
      create: {
        userId: auth.userId,
        onboardingCompleted: d.onboardingCompleted ?? false,
        themeMode: d.themeMode ?? "dark",
        dateFormat: d.dateFormat ?? "dd MMM yyyy",
        numberFormat: d.numberFormat ?? "en_IN",
        weekStartDay: d.weekStartDay ?? 6,
        lastUsedAccountId: d.lastUsedAccountId ?? null,
        createdAt: d.createdAt ?? now,
        updatedAt: d.updatedAt ?? now,
        deletedAt: d.deletedAt ?? null,
        serverUpdatedAt: now,
      },
      update: {
        ...(d.onboardingCompleted !== undefined && {
          onboardingCompleted: d.onboardingCompleted,
        }),
        ...(d.themeMode !== undefined && { themeMode: d.themeMode }),
        ...(d.dateFormat !== undefined && { dateFormat: d.dateFormat }),
        ...(d.numberFormat !== undefined && { numberFormat: d.numberFormat }),
        ...(d.weekStartDay !== undefined && { weekStartDay: d.weekStartDay }),
        ...(d.lastUsedAccountId !== undefined && {
          lastUsedAccountId: d.lastUsedAccountId,
        }),
        updatedAt: now,
        serverUpdatedAt: now,
      },
    });

    return jsonOk({ settings: saved });
  } catch (err) {
    console.error("[PATCH /api/settings]", err);
    return jsonError("Failed to update settings", 500);
  }
}
