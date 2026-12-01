import { eq } from "drizzle-orm";
import { NextResponse } from "next/server";
import { getDb } from "@/db";
import { users } from "@/db/schema";
import { hashPassword, normalizeEmail, verifyPassword } from "@/lib/server/password-auth";

export async function POST(request: Request) {
  const form = await request.formData();
  const email = normalizeEmail(form.get("email"));
  const password = String(form.get("password") || "");

  if (!email || !password) {
    return NextResponse.json({ error: "missing fields" });
  }

  const [user] = await getDb().select().from(users).where(eq(users.email, email)).limit(1);
  if (!user) {
    return NextResponse.json({ error: "user not found", email });
  }

  const hasPassword = !!user.passwordHash && !!user.passwordSalt;
  if (!hasPassword) {
    return NextResponse.json({ error: "no password set", email });
  }

  const reHash = await hashPassword(password, user.passwordSalt);
  const valid = await verifyPassword(password, user.passwordSalt, user.passwordHash!, user.passwordIterations);

  return NextResponse.json({
    found: true,
    active: user.active,
    storedIterations: user.passwordIterations,
    codeIterations: reHash.iterations,
    iterationsMatch: user.passwordIterations === reHash.iterations,
    saltLen: user.passwordSalt!.length,
    storedHashLen: user.passwordHash!.length,
    reHashLen: reHash.hash.length,
    hashesMatch: user.passwordHash === reHash.hash,
    verifyResult: valid,
  });
}
