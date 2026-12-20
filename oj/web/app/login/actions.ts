"use server";
import { redirect } from "next/navigation";
import { createSession, destroySession, hashPassword, verifyPassword } from "@/lib/auth";
import { one } from "@/lib/db";

const norm = (v: FormDataEntryValue | null) => String(v ?? "").trim().toLowerCase();

export async function login(_: string | null, form: FormData): Promise<string | null> {
  const email = norm(form.get("email"));
  const u = await one<{ id: string; password_hash: string }>("select id, password_hash from users where email = $1", [email]);
  // verify เสมอแม้ไม่พบผู้ใช้ เพื่อไม่ให้เวลาตอบเผยว่าอีเมลมีอยู่หรือไม่
  const ok = await verifyPassword(String(form.get("password") ?? ""), u?.password_hash ?? "scrypt$00$00");
  if (!u || !ok) return "อีเมลหรือรหัสผ่านไม่ถูกต้อง";
  await createSession(u.id);
  redirect("/");
}

export async function signup(_: string | null, form: FormData): Promise<string | null> {
  if (process.env.ALLOW_SIGNUP === "false") return "ปิดรับสมัครสมาชิก";
  const email = norm(form.get("email"));
  const password = String(form.get("password") ?? "");
  if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) return "อีเมลไม่ถูกต้อง";
  if (password.length < 6) return "รหัสผ่านต้องยาวอย่างน้อย 6 ตัว";
  if (await one("select 1 from users where email = $1", [email])) return "อีเมลนี้ถูกใช้แล้ว";
  // ผู้ใช้คนแรกของระบบเป็นแอดมินอัตโนมัติ
  const u = await one<{ id: string }>(
    `insert into users (email, password_hash, display_name, is_admin)
     values ($1, $2, $3, not exists (select 1 from users)) returning id`,
    [email, await hashPassword(password), email.split("@")[0]]);
  await createSession(u!.id);
  redirect("/");
}

export async function logout() {
  await destroySession();
  redirect("/login");
}
