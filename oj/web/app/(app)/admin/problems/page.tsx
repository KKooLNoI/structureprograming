import Link from "next/link";
import { requireAdmin } from "@/lib/admin";
import { query } from "@/lib/db";
import ProblemForm from "@/components/ProblemForm";
import { createProblem, loadStarterProblems } from "../actions";

export const maxDuration = 60; // โหลดโจทย์ตั้งต้นใช้เวลานานกว่า 10 วินาทีเริ่มต้น

export default async function AdminProblems({ searchParams }: PageProps<"/admin/problems">) {
  const sp = await searchParams;
  await requireAdmin();
  const data = await query<{ id: number; code: string; title: string; language: string }>(
    "select id, code, title, language from problems order by code");
  return (
    <>
      <h1 className="text-xl font-bold mb-3">จัดการโจทย์ ({data.length})</h1>
      {sp.loaded && <p className="mb-3" style={{ color: "var(--ok)" }}>โหลดโจทย์ตั้งต้นแล้ว</p>}
      {sp.error && <p className="mb-3" style={{ color: "var(--bad)" }} role="alert">โหลดไม่สำเร็จ: {String(sp.error)}</p>}
      <form action={loadStarterProblems} className="mb-6">
        <button className="go">โหลดโจทย์ตั้งต้น 119 ข้อ</button>
        <span className="meta ml-3">กดซ้ำได้ (อัปเดตตามรหัสโจทย์ ไม่สร้างซ้ำ)</span>
      </form>
      <ul className="mb-8 flex flex-col gap-1">
        {data.map((p) => (
          <li key={p.id}>
            <Link className="underline font-mono" href={`/admin/problems/${p.id}`}>{p.code}</Link> {p.title}
            <span className="text-xs border rounded px-1 ml-2">{p.language}</span>
          </li>
        ))}
      </ul>
      <h2 className="font-bold mb-2">เพิ่มโจทย์ใหม่</h2>
      <ProblemForm action={createProblem} button="สร้างโจทย์" />
    </>
  );
}
