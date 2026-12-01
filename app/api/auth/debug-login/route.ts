import { count, eq, isNotNull } from "drizzle-orm";
import { NextResponse } from "next/server";
import { getDb } from "@/db";
import { users } from "@/db/schema";
import { hashPassword, verifyPassword } from "@/lib/server/password-auth";

export async function GET() {
  const [{ total }] = await getDb().select({ total: count() }).from(users).where(isNotNull(users.passwordHash));
  if (total === 0) {
    return NextResponse.json({ error: "no users with passwords", total });
  }

  const [user] = await getDb().select().from(users).where(isNotNull(users.passwordHash)).limit(1);
  if (!user?.passwordHash || !user.passwordSalt) {
    return NextResponse.json({ error: "user missing hash/salt" });
  }

  const testPw = "DiagTest_12345";
  const selfTest = await hashPassword(testPw, user.passwordSalt);
  const selfVerify = await verifyPassword(testPw, user.passwordSalt, selfTest.hash, selfTest.iterations);

  return NextResponse.json({
    usersWithPassword: total,
    storedIterations: user.passwordIterations,
    codeIterations: selfTest.iterations,
    iterationsMatch: user.passwordIterations === selfTest.iterations,
    saltLen: user.passwordSalt.length,
    storedHashLen: user.passwordHash.length,
    selfTestVerify: selfVerify,
    iterationsType: typeof user.passwordIterations,
  });
}
