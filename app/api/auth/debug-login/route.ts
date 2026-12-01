import { count, isNotNull } from "drizzle-orm";
import { NextResponse } from "next/server";
import { getDb } from "@/db";
import { users } from "@/db/schema";

export async function GET() {
  const [{ total }] = await getDb().select({ total: count() }).from(users).where(isNotNull(users.passwordHash));

  return NextResponse.json({
    usersWithPassword: total,
    resetDbEnv: process.env.RESET_DB ?? "not set",
    volumePath: process.env.RAILWAY_VOLUME_MOUNT_PATH ?? "not set",
  });
}
