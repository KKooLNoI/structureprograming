import { notFound } from "next/navigation";
import { getUser, type User } from "@/lib/auth";

export async function isAdmin(): Promise<boolean> {
  return (await getUser())?.is_admin === true;
}

// หน้าแอดมิน: ไม่ใช่แอดมิน -> 404
export async function requireAdmin(): Promise<User> {
  const u = await getUser();
  if (!u?.is_admin) notFound();
  return u;
}

export const LANGS = ["C", "Python", "SQL"] as const;
export const EXT: Record<string, string> = { C: ".c", Python: ".py", SQL: ".sql" };
