import { NextResponse } from "next/server";
import { hashPassword, verifyPassword } from "@/lib/server/password-auth";

export async function GET() {
  const testPassword = "TestPassword123";
  const result = await hashPassword(testPassword);
  const verified = await verifyPassword(testPassword, result.salt, result.hash, result.iterations);
  const result2 = await hashPassword(testPassword, result.salt);
  return NextResponse.json({
    verified,
    hashMatch: result.hash === result2.hash,
    hash1: result.hash.slice(0, 12),
    hash2: result2.hash.slice(0, 12),
    saltLen: result.salt.length,
    hashLen: result.hash.length,
    iterations: result.iterations,
  });
}
