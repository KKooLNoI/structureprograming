"use server";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export async function login(_: string | null, form: FormData): Promise<string | null> {
  const supabase = await createClient();
  const { error } = await supabase.auth.signInWithPassword({
    email: String(form.get("email")),
    password: String(form.get("password")),
  });
  if (error) return "อีเมลหรือรหัสผ่านไม่ถูกต้อง";
  redirect("/");
}

export async function signup(_: string | null, form: FormData): Promise<string | null> {
  const supabase = await createClient();
  const { data, error } = await supabase.auth.signUp({
    email: String(form.get("email")),
    password: String(form.get("password")),
  });
  if (error) return error.message;
  if (!data.session) return "สมัครแล้ว กรุณายืนยันอีเมลก่อนเข้าสู่ระบบ";
  redirect("/");
}

export async function logout() {
  const supabase = await createClient();
  await supabase.auth.signOut();
  redirect("/login");
}
