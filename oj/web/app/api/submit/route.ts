import { randomUUID } from "node:crypto";
import { NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";
import { EXT } from "@/lib/admin";

const MAX_BYTES = 100 * 1024;

export async function POST(request: Request) {
  const supabase = await createClient();
  const { data: auth } = await supabase.auth.getClaims();
  const userId = auth?.claims?.sub;
  if (!userId) return NextResponse.json({ error: "ยังไม่ได้เข้าสู่ระบบ" }, { status: 401 });

  const form = await request.formData();
  const file = form.get("file");
  const problemId = Number(form.get("problemId"));
  if (!(file instanceof File) || !Number.isInteger(problemId)) {
    return NextResponse.json({ error: "ข้อมูลไม่ถูกต้อง" }, { status: 400 });
  }
  if (file.size === 0 || file.size > MAX_BYTES) {
    return NextResponse.json({ error: "ไฟล์ต้องไม่เกิน 100KB" }, { status: 400 });
  }
  const { data: problem } = await supabase.from("problems").select("id,language").eq("id", problemId).maybeSingle();
  if (!problem) return NextResponse.json({ error: "ไม่พบโจทย์" }, { status: 404 });
  // ตรวจนามสกุลตามภาษาของโจทย์ ฝั่งเซิร์ฟเวอร์ (ไม่เชื่อ client)
  const ext = EXT[problem.language];
  if (!ext || !file.name.toLowerCase().endsWith(ext)) {
    return NextResponse.json({ error: `โจทย์นี้ต้องส่งไฟล์ ${ext}` }, { status: 400 });
  }

  // ตั้งชื่อไฟล์เอง ไม่ใช้ชื่อจากผู้ใช้
  const path = `${userId}/${randomUUID()}${ext}`;
  const up = await supabase.storage.from("submissions").upload(path, file, { contentType: "text/plain" });
  if (up.error) return NextResponse.json({ error: "อัปโหลดไม่สำเร็จ" }, { status: 500 });

  const { data, error } = await supabase
    .from("submissions")
    .insert({ problem_id: problemId, source_path: path })
    .select("id")
    .single();
  if (error) return NextResponse.json({ error: "บันทึกไม่สำเร็จ" }, { status: 500 });
  return NextResponse.json({ id: data.id });
}
