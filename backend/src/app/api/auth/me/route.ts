import { prisma } from "@/lib/prisma";
import { requireAuth } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";

export async function OPTIONS() {
  return corsPreflight();
}

export async function GET(request: Request) {
  const auth = await requireAuth(request);
  if (!auth) {
    return jsonError("Unauthorized", 401);
  }

  const user = await prisma.user.findUnique({
    where: { id: auth.userId },
    select: {
      id: true,
      email: true,
      name: true,
      createdAt: true,
    },
  });

  if (!user) {
    return jsonError("User not found", 404);
  }

  return jsonOk({ user });
}
