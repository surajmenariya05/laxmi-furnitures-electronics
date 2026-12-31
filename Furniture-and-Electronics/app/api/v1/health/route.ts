import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";

export const dynamic = "force-dynamic";

export async function GET() {
  try {
    // Keep Neon serverless database active and verify connection
    await prisma.$queryRawUnsafe("SELECT 1");
    return NextResponse.json({ status: "ok", timestamp: new Date().toISOString() });
  } catch (error: any) {
    console.error("Health check / keep-alive failed:", error);
    const msg = String(error?.message || "");
    const isQuotaError = /usage limit|quota|compute allowance/i.test(msg);
    return NextResponse.json(
      {
        status: "error",
        message: isQuotaError
          ? "Database monthly free-tier limit reached. Please wait for quota reset or upgrade the database plan."
          : msg || "Database connection error",
      },
      { status: isQuotaError ? 503 : 500 }
    );
  }
}
