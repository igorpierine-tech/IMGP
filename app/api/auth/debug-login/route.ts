import { count, eq, isNotNull } from "drizzle-orm";
import { NextResponse } from "next/server";
import { getDb } from "@/db";
import { users } from "@/db/schema";
import { hashPassword, verifyPassword, normalizeEmail, PASSWORD_ITERATIONS } from "@/lib/server/password-auth";
import { verifyCsrfToken, getCsrfToken } from "@/lib/server/csrf";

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

  let csrfInfo = null;
  try {
    const token = await getCsrfToken();
    csrfInfo = { tokenGenerated: true, tokenLength: token.length };
  } catch (err: unknown) {
    csrfInfo = { tokenGenerated: false, error: String(err) };
  }

  return NextResponse.json({
    usersWithPassword: total,
    selfTest,
    userInfo,
    csrfInfo,
  });
}

export async function POST(request: Request) {
  const steps: Record<string, unknown> = {};

  try {
    const form = await request.formData();
    const email = normalizeEmail(form.get("email"));
    const password = String(form.get("password") || "");
    const csrfToken = form.get("_csrf") as string | null;

    steps.emailNormalized = email || "(empty)";
    steps.hasPassword = password.length > 0;
    steps.hasCsrf = !!csrfToken;

    const csrfError = await verifyCsrfToken(request, csrfToken);
    steps.csrfValid = csrfError === null;
    steps.csrfError = csrfError;

    if (!email || !password) {
      steps.result = "FAIL: empty email or password";
      return NextResponse.json(steps);
    }

    const [user] = await getDb().select().from(users).where(eq(users.email, email)).limit(1);
    steps.userFound = !!user;
    steps.userActive = user?.active ?? null;
    steps.hasHash = !!user?.passwordHash;
    steps.hasSalt = !!user?.passwordSalt;
    steps.storedIterations = user?.passwordIterations ?? null;

    if (!user?.passwordHash || !user.passwordSalt || !user.active) {
      steps.result = "FAIL: no hash/salt or inactive";
      return NextResponse.json(steps);
    }

    if (user.lockedUntil && user.lockedUntil.getTime() > Date.now()) {
      steps.result = "FAIL: account locked";
      steps.lockedUntil = user.lockedUntil.toISOString();
      return NextResponse.json(steps);
    }

    const valid = await verifyPassword(password, user.passwordSalt, user.passwordHash, user.passwordIterations);
    steps.passwordValid = valid;
    steps.result = valid ? "SUCCESS: password verified" : "FAIL: wrong password";
  } catch (err: unknown) {
    steps.error = String(err);
    steps.result = "FAIL: exception";
  }

  return NextResponse.json(steps);
}
