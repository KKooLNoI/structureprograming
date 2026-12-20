import { NextResponse } from "next/server";
import { getUser } from "@/lib/auth";
import { one } from "@/lib/db";
import { EXT } from "@/lib/admin";

const MAX_BYTES = 100 * 1024;

export async function POST(request: Request) {
  const user = await getUser();
  if (!user) return NextResponse.json({ error: "ยังไม่ได้เข้าสู่ระบบ" }, { status: 401 });

  const form = await request.formData();
  const file = form.get("file");
  const problemId = Number(form.get("problemId"));
  if (!(file instanceof File) || !Number.isInteger(problemId)) {
    return NextResponse.json({ error: "ข้อมูลไม่ถูกต้อง" }, { status: 400 });
  }
  // ตรวจขนาดฝั่งเซิร์ฟเวอร์ (ไม่เชื่อ client)
  if (file.size === 0 || file.size > MAX_BYTES) {
    return NextResponse.json({ error: "ไฟล์ต้องไม่เกิน 100KB" }, { status: 400 });
  }
  const problem = await one<{ id: number; language: string }>("select id, language from problems where id = $1", [problemId]);
  if (!problem) return NextResponse.json({ error: "ไม่พบโจทย์" }, { status: 404 });
  // ตรวจนามสกุลตามภาษาของโจทย์
  const ext = EXT[problem.language];
  if (!ext || !file.name.toLowerCase().endsWith(ext)) {
    return NextResponse.json({ error: `โจทย์นี้ต้องส่งไฟล์ ${ext}` }, { status: 400 });
  }
  const source = await file.text();
  if (source.includes("\u0000")) return NextResponse.json({ error: "ไฟล์ไม่ใช่ข้อความ" }, { status: 400 });

  // เก็บโค้ดลงฐานข้อมูลโดยตรง (ไม่มีชื่อไฟล์จากผู้ใช้ไปถึงระบบไฟล์เลย)
  const row = await one<{ id: number }>(
    "insert into submissions (user_id, problem_id, source_code) values ($1,$2,$3) returning id",
    [user.id, problem.id, source]);
  return NextResponse.json({ id: row!.id });
}
