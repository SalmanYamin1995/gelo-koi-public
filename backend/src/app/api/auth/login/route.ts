import { z } from "zod";
import { prisma } from "@/lib/prisma";
import { issueTokenPair, verifyPassword } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";

const loginSchema = z.object({
  email: z.string().trim().email().toLowerCase(),
  password: z.string().min(1),
});

export async function OPTIONS() {
  return corsPreflight();
}

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const parsed = loginSchema.safeParse(body);
    if (!parsed.success) {
      return jsonError("Invalid email or password format", 400);
    }

    const { email, password } = parsed.data;
    const user = await prisma.user.findUnique({ where: { email } });
    if (!user) {
      return jsonError("Invalid email or password", 401);
    }

    const valid = await verifyPassword(password, user.passwordHash);
    if (!valid) {
      return jsonError("Invalid email or password", 401);
    }

    const tokens = await issueTokenPair({ userId: user.id, email: user.email });
    return jsonOk({
      user: {
        id: user.id,
        email: user.email,
        name: user.name,
        createdAt: user.createdAt,
      },
      ...tokens,
    });
  } catch (err) {
    console.error("[POST /api/auth/login]", err);
    return jsonError("Failed to log in", 500);
  }
}
