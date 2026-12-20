import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export async function isAdmin(): Promise<boolean> {
  const supabase = await createClient();
  const { data } = await supabase.rpc("is_admin");
  return data === true;
}

// ใช้ใน Server Component/Action ของหน้าแอดมิน: ไม่ใช่แอดมิน -> 404
export async function requireAdmin() {
  if (!(await isAdmin())) notFound();
  return createClient();
}

export const LANGS = ["C", "Python", "SQL"] as const;
export const EXT: Record<string, string> = { C: ".c", Python: ".py", SQL: ".sql" };
