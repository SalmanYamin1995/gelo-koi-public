import { z } from "zod";
import { prisma } from "@/lib/prisma";
import { hashPassword, issueTokenPair } from "@/lib/auth";
import { corsPreflight, jsonError, jsonOk } from "@/lib/json";

const registerSchema = z.object({
  email: z.string().trim().email().toLowerCase(),
  password: z.string().min(6, "Password must be at least 6 characters").max(128),
  name: z.string().trim().min(1).max(100).optional(),
});

export async function OPTIONS() {
  return corsPreflight();
}

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const parsed = registerSchema.safeParse(body);
    if (!parsed.success) {
      return jsonError("Invalid input", 400, parsed.error.flatten().fieldErrors);
    }

    const { email, password, name } = parsed.data;
    const existing = await prisma.user.findUnique({ where: { email } });
    if (existing) {
      return jsonError("An account with this email already exists", 409);
    }

    const passwordHash = await hashPassword(password);
    const user = await prisma.user.create({
      data: {
        email,
        passwordHash,
        name: name ?? null,
      },
      select: {
        id: true,
        email: true,
        name: true,
        createdAt: true,
      },
    });

    const tokens = await issueTokenPair({ userId: user.id, email: user.email });
    return jsonOk({ user, ...tokens }, 201);
  } catch (err) {
    console.error("[POST /api/auth/register]", err);
    return jsonError("Failed to register user", 500);
  }
}
