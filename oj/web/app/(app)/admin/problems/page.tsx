import Link from "next/link";
import { requireAdmin } from "@/lib/admin";
import { query } from "@/lib/db";
import ProblemForm from "@/components/ProblemForm";
import { createProblem } from "../actions";

export default async function AdminProblems() {
  await requireAdmin();
  const data = await query<{ id: number; code: string; title: string; language: string }>(
    "select id, code, title, language from problems order by code");
  return (
    <>
      <h1 className="text-xl font-bold mb-3">จัดการโจทย์</h1>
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
