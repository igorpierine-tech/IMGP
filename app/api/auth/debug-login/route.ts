import { count, eq, isNotNull } from "drizzle-orm";
import { NextResponse } from "next/server";
import { getDb } from "@/db";
import { users } from "@/db/schema";
import { hashPassword, verifyPassword, normalizeEmail, PASSWORD_ITERATIONS } from "@/lib/server/password-auth";

export async function GET(request: Request) {
  const url = new URL(request.url);
  const email = normalizeEmail(url.searchParams.get("e") || "");

  const [{ total }] = await getDb().select({ total: count() }).from(users).where(isNotNull(users.passwordHash));

  const selfTest = await (async () => {
    try {
      const pwd = await hashPassword("TestPassword1");
      const ok = await verifyPassword("TestPassword1", pwd.salt, pwd.hash, pwd.iterations);
      return { hashOk: true, verifyOk: ok, iterations: pwd.iterations };
    } catch (err: unknown) {
      return { hashOk: false, error: String(err) };
    }
  })();

  let userInfo = null;
  if (email) {
    const [user] = await getDb().select().from(users).where(eq(users.email, email)).limit(1);
    if (user) {
      userInfo = {
        exists: true,
        active: user.active,
        hasHash: !!user.passwordHash,
        hasSalt: !!user.passwordSalt,
        storedIterations: user.passwordIterations,
        iterationsType: typeof user.passwordIterations,
        hashLength: user.passwordHash?.length ?? 0,
        saltLength: user.passwordSalt?.length ?? 0,
        codeIterations: PASSWORD_ITERATIONS,
        iterationsMatch: user.passwordIterations === PASSWORD_ITERATIONS,
      };
    } else {
      userInfo = { exists: false };
    }
  }

  return NextResponse.json({
    usersWithPassword: total,
    selfTest,
    userInfo,
  });
}
