"use server";
import { redirect } from "next/navigation";
import { createSession, destroySession, hashPassword, verifyPassword } from "@/lib/auth";
import { one } from "@/lib/db";
import { clearLoginFailures, clientIp, loginBlockedMinutes, recordLoginFailure, recordSignup, signupBlockedMinutes } from "@/lib/ratelimit";

const norm = (v: FormDataEntryValue | null) => String(v ?? "").trim().toLowerCase();

export async function login(_: string | null, form: FormData): Promise<string | null> {
  const email = norm(form.get("email")).slice(0, 254);
  const ip = await clientIp();
  const wait = await loginBlockedMinutes(email, ip);
  if (wait) return `ลองผิดหลายครั้งเกินไป กรุณารอ ${wait} นาทีแล้วลองใหม่`;
  const u = await one<{ id: string; password_hash: string }>("select id, password_hash from users where email = $1", [email]);
  // verify เสมอแม้ไม่พบผู้ใช้ เพื่อไม่ให้เวลาตอบเผยว่าอีเมลมีอยู่หรือไม่
  const ok = await verifyPassword(String(form.get("password") ?? ""), u?.password_hash ?? "scrypt$00$00");
  if (!u || !ok) {
    await recordLoginFailure(email, ip);
    return "username หรือรหัสผ่านไม่ถูกต้อง";
  }
  await clearLoginFailures(email);
  await createSession(u.id);
  redirect("/");
}

export async function signup(_: string | null, form: FormData): Promise<string | null> {
  if (process.env.ALLOW_SIGNUP === "false") return "ปิดรับสมัครสมาชิก";
  const ip = await clientIp();
  const wait = await signupBlockedMinutes(ip);
  if (wait) return `สมัครถี่เกินไป กรุณารอ ${wait} นาทีแล้วลองใหม่`;
  await recordSignup(ip);
  const email = norm(form.get("email")).slice(0, 254);
  const password = String(form.get("password") ?? "");
  // ฟิลด์ "email" ในฐานข้อมูลใช้เก็บ username (a-z 0-9 _ . - ยาว 3-32; ยังรับรูปแบบอีเมลเดิมได้)
  if (!/^[a-z0-9_.@-]{3,64}$/.test(email)) return "username ใช้ได้เฉพาะ a-z 0-9 _ . - ยาว 3-32 ตัว";
  if (password.length < 6) return "รหัสผ่านต้องยาวอย่างน้อย 6 ตัว";
  if (await one("select 1 from users where email = $1", [email])) return "username นี้ถูกใช้แล้ว";
  // ถ้าตั้ง ADMIN_EMAIL (ใส่เป็น username ได้): ตอนยังไม่มีผู้ใช้เลย เฉพาะชื่อนี้เท่านั้นที่สมัครได้ (กันคนอื่นชิงเป็นแอดมินบน URL สาธารณะ)
  const adminEmail = (process.env.ADMIN_EMAIL ?? "").trim().toLowerCase();
  if (adminEmail && email !== adminEmail && !(await one("select 1 from users limit 1"))) {
    return "ระบบยังไม่เปิดรับสมัคร (รอแอดมินสมัครก่อน)";
  }
  // ผู้ใช้คนแรกของระบบเป็นแอดมินอัตโนมัติ
  await one(
    `insert into users (email, password_hash, display_name, is_admin)
     values ($1, $2, $3, not exists (select 1 from users)) returning id`,
    [email, await hashPassword(password), email.split("@")[0]]);
  // สมัครเสร็จแล้วให้ไปล็อกอินเอง (ไม่ล็อกอินให้อัตโนมัติ)
  redirect("/login?registered=1");
}

export async function logout() {
  await destroySession();
  redirect("/login");
}
