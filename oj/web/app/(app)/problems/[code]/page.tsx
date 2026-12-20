import { notFound } from "next/navigation";
import { requireUser } from "@/lib/auth";
import { query, one } from "@/lib/db";
import { EXT } from "@/lib/admin";
import SubmitEditor from "@/components/SubmitEditor";

export default async function ProblemPage({ params }: PageProps<"/problems/[code]">) {
  const { code } = await params;
  const user = await requireUser();
  const p = await one<{ id: number; code: string; title: string; language: string; statement: string;
    time_limit_ms: number; require_fns: string[]; forbid_kw: string[]; max_score: number; tests: number }>(
    `select p.id, p.code, p.title, p.language, p.statement, p.time_limit_ms, p.require_fns, p.forbid_kw,
            p.max_score::float8 as max_score, (select count(*)::int from test_cases t where t.problem_id = p.id) as tests
     from problems p where p.code = $1`, [decodeURIComponent(code)]);
  if (!p) notFound();
  const samples = await query<{ n: number; input: string; expected_output: string }>(
    "select n, input, expected_output from test_cases where problem_id = $1 and not is_hidden order by n limit 2", [p.id]);
  const best = await one<{ best: number | null; last: number | null; attempts: number }>(
    `select max(score)::float8 as best,
            (array_agg(score order by created_at desc))[1]::float8 as last, count(*)::int as attempts
     from submissions where user_id = $1 and problem_id = $2 and status in ('done','compile_error')`, [user.id, p.id]);
  const m = /^W(\d+)_(.+)$/.exec(p.code);
  return (
    <>
      <div className="card">
        <h2>{p.title}</h2>
        <div className="meta">
          {m ? `Week ${Number(m[1])} · ข้อ ${m[2]}` : p.code} · {p.language} · {p.tests} test case · time limit {p.time_limit_ms / 1000}s
          {" · "}ล่าสุด {best?.last ?? "-"} · สูงสุด {best?.best ?? "-"} / {p.max_score}
          {p.require_fns.map((f) => <span key={f} className="pill rule">ต้องมีฟังก์ชัน {f}()</span>)}
          {p.forbid_kw.map((f) => <span key={f} className="pill rule">ห้ามใช้ {f}</span>)}
        </div>
        <div className="stmt">{p.statement}</div>
        {samples.map((s, i) => (
          <div key={s.n} className="samples">
            <div><b>ตัวอย่าง Input {i + 1}</b><pre>{s.input}</pre></div>
            <div><b>Output</b><pre>{s.expected_output}</pre></div>
          </div>
        ))}
      </div>
      <SubmitEditor problemId={p.id} code={p.code} language={p.language} ext={EXT[p.language]} />
    </>
  );
}
