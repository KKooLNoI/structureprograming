import { notFound } from "next/navigation";
import { requireAdmin } from "@/lib/admin";
import { one, query } from "@/lib/db";
import ProblemForm from "@/components/ProblemForm";
import { addTestCase, removeTestCase, rejudge, updateProblem } from "../../actions";

type Problem = { id: number; code: string; title: string; language: string; compare_mode: string;
  time_limit_ms: number; memory_limit_mb: number; max_score: number; statement: string;
  require_fns: string[]; forbid_kw: string[] };
type Case = { id: number; n: number; input: string; expected_output: string; weight: number; is_hidden: boolean };

export default async function AdminProblem({ params }: PageProps<"/admin/problems/[id]">) {
  await requireAdmin();
  const { id: raw } = await params;
  if (!/^\d+$/.test(raw)) notFound();
  const id = Number(raw);
  const p = await one<Problem>("select id, code, title, language, compare_mode, time_limit_ms, memory_limit_mb, max_score::float8 as max_score, statement, require_fns, forbid_kw from problems where id = $1", [id]);
  if (!p) notFound();
  const cases = await query<Case>("select * from test_cases where problem_id = $1 order by n", [id]);
  const isSql = p.language === "SQL";
  const ta = "border rounded px-2 py-1 bg-transparent w-full font-mono text-xs";
  return (
    <>
      <h1 className="text-xl font-bold mb-3">{p.code} · {p.title}</h1>
      <ProblemForm action={updateProblem.bind(null, id)} p={p} button="บันทึกโจทย์" />

      <form action={rejudge.bind(null, { problem: id })} className="my-4">
        <button className="border rounded px-3 py-1 text-sm">Rejudge ทุก submission ของโจทย์นี้</button>
      </form>

      <h2 className="font-bold mt-6 mb-2">Test cases ({cases.length})</h2>
      <ul className="flex flex-col gap-2 mb-6">
        {cases.map((c) => (
          <li key={c.id} className="border rounded p-2 text-xs">
            <div className="flex gap-3 mb-1">
              <b>#{c.n}</b><span>weight {c.weight}</span>{c.is_hidden && <span>(ซ่อน)</span>}
              <form action={removeTestCase.bind(null, id, c.id)} className="ml-auto">
                <button className="text-red-600 underline">ลบ</button>
              </form>
            </div>
            <pre className="whitespace-pre-wrap font-mono">{isSql ? "setup:\n" : "input:\n"}{c.input}</pre>
            <pre className="whitespace-pre-wrap font-mono mt-1">expected:{"\n"}{c.expected_output}</pre>
          </li>
        ))}
      </ul>

      <h3 className="font-bold mb-2">เพิ่ม test case</h3>
      <form action={addTestCase.bind(null, id)} className="flex flex-col gap-2 text-sm">
        <label>{isSql ? "Setup SQL (CREATE TABLE / INSERT)" : "Input (stdin)"}
          <textarea name="input" rows={4} className={ta} /></label>
        <label>Expected output<textarea name="expected_output" rows={3} className={ta} /></label>
        <div className="flex gap-4 items-center">
          <label>weight <input name="weight" type="number" min={1} defaultValue={1} className="border rounded px-2 py-1 w-16 bg-transparent" /></label>
          <label><input name="is_hidden" type="checkbox" /> ซ่อน (ไม่เปิดเผยผลให้ผู้ส่ง)</label>
          <button className="ml-auto bg-blue-600 text-white rounded px-3 py-1">เพิ่ม</button>
        </div>
      </form>
    </>
  );
}
