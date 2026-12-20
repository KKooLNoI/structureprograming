import { headers } from "next/headers";
import { one, query } from "@/lib/db";

// Rate limit เก็บใน PostgreSQL (ทนการรีสตาร์ท และใช้ได้หลาย instance)
//  - login: ผิดเกิน MAX_PER_EMAIL ครั้งภายใน WINDOW_MIN นาที (ต่ออีเมล) หรือ MAX_PER_IP ครั้ง (ต่อ IP) -> ถูกบล็อกจนครบหน้าต่างเวลา
//  - signup: ไม่เกิน SIGNUP_PER_IP ครั้งต่อชั่วโมงต่อ IP
// IP อ่านจาก X-Forwarded-For เฉพาะเมื่อตั้ง TRUST_PROXY=true (อยู่หลัง reverse proxy/tunnel ที่เราคุมเอง)
// มิฉะนั้นใครก็ปลอม header เพื่อหลบ limit ได้ — กรณีไม่รู้ IP จะนับเฉพาะต่ออีเมล
const WINDOW_MIN = 15;
const MAX_PER_EMAIL = 5;
const MAX_PER_IP = 30;
const SIGNUP_PER_IP = 10;

export async function clientIp(): Promise<string | null> {
  if (process.env.TRUST_PROXY !== "true") return null;
  const h = await headers();
  const fwd = h.get("x-forwarded-for")?.split(",")[0]?.trim() || h.get("x-real-ip");
  return fwd && fwd.length <= 64 ? fwd : null;
}

type Counted = { n: number; oldest: Date | null };

async function count(kind: string, col: "email" | "ip", val: string, windowSql: string): Promise<Counted> {
  const r = await one<Counted>(
    `select count(*)::int as n, min(at) as oldest from login_failures
     where kind = $1 and ${col} = $2 and at > now() - ${windowSql}`, [kind, val]);
  return r ?? { n: 0, oldest: null };
}

function minutesLeft(oldest: Date | null, windowMin: number): number {
  if (!oldest) return windowMin;
  const ms = oldest.getTime() + windowMin * 60_000 - Date.now();
  return Math.max(1, Math.ceil(ms / 60_000));
}

// คืนจำนวนนาทีที่ต้องรอ ถ้าถูกบล็อก ไม่งั้น null
export async function loginBlockedMinutes(email: string, ip: string | null): Promise<number | null> {
  const win = `interval '${WINDOW_MIN} minutes'`;
  const e = await count("login", "email", email, win);
  if (e.n >= MAX_PER_EMAIL) return minutesLeft(e.oldest, WINDOW_MIN);
  if (ip) {
    const i = await count("login", "ip", ip, win);
    if (i.n >= MAX_PER_IP) return minutesLeft(i.oldest, WINDOW_MIN);
  }
  return null;
}

export async function recordLoginFailure(email: string, ip: string | null) {
  await query("insert into login_failures (kind, email, ip) values ('login', $1, $2)", [email, ip]);
  await query("delete from login_failures where at < now() - interval '1 day'"); // เก็บกวาดของเก่า
}

// ล็อกอินสำเร็จ -> ล้างประวัติผิดของอีเมลนั้น
export async function clearLoginFailures(email: string) {
  await query("delete from login_failures where kind = 'login' and email = $1", [email]);
}

export async function signupBlockedMinutes(ip: string | null): Promise<number | null> {
  if (!ip) return null;
  const s = await count("signup", "ip", ip, "interval '1 hour'");
  return s.n >= SIGNUP_PER_IP ? minutesLeft(s.oldest, 60) : null;
}

export async function recordSignup(ip: string | null) {
  if (ip) await query("insert into login_failures (kind, ip) values ('signup', $1)", [ip]);
}
