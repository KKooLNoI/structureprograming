import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import AutoRefresh from "@/components/AutoRefresh";
import { isAdmin } from "@/lib/admin";
import { rejudge } from "../../admin/actions";
import { STATUS_LABEL, VERDICT_LABEL } from "@/lib/status";

type Case = { n: number; verdict: string; ms: number; hidden: boolean; input?: string; expected?: string; actual?: string };

export default async function SubmissionDetail({ params }: PageProps<"/submissions/[id]">) {
  const { id } = await params;
  const supabase = await createClient();
  const { data: s } = await supabase
    .from("submissions")
    .select("id,status,score,detail_json,problems(code,title,max_score)")
    .eq("id", id)
    .maybeSingle(); // RLS: ของคนอื่นจะไม่ถูกคืนมา
  if (!s) notFound();
  const p = s.problems as unknown as { code: string; title: string; max_score: number };
  const d = (s.detail_json ?? {}) as { cases?: Case[]; compile_log?: string; passed?: number; total?: number };
  const admin = await isAdmin();
  const waiting = s.status === "pending" || s.status === "running";
  return (
    <>
      <h1 className="text-xl font-bold">#{s.id} · {p.code} {p.title}</h1>
      <p className="my-2">สถานะ: <b>{STATUS_LABEL[s.status]}</b> · คะแนน {s.score}/{p.max_score}
        {d.total ? ` · ผ่าน ${d.passed}/${d.total} test case` : ""}</p>
      {waiting && <AutoRefresh />}
      {admin && !waiting && (
        <form action={rejudge.bind(null, { submission: s.id })}>
          <button className="border rounded px-3 py-1 text-sm">Rejudge</button>
        </form>
      )}
      {s.status === "compile_error" && (
        <pre className="bg-red-50 dark:bg-red-950 p-3 rounded text-sm overflow-x-auto whitespace-pre-wrap">{d.compile_log}</pre>
      )}
      {s.status === "error" && <p className="text-red-600">ระบบตรวจผิดพลาด ลองส่งใหม่อีกครั้ง</p>}
      <ul className="flex flex-col gap-2 mt-3">
        {(d.cases ?? []).map((c) => (
          <li key={c.n} className="border rounded p-3 text-sm">
            <div className="flex gap-3">
              <span>Test {c.n}{c.hidden ? " (ซ่อน)" : ""}</span>
              <b className={c.verdict === "pass" ? "text-green-600" : "text-red-600"}>{VERDICT_LABEL[c.verdict] ?? c.verdict}</b>
              <span className="ml-auto opacity-60">{c.ms} ms</span>
            </div>
            {!c.hidden && c.verdict === "fail" && (
              <pre className="mt-2 whitespace-pre-wrap font-mono text-xs">
{`input:    ${JSON.stringify(c.input)}\nexpected: ${JSON.stringify(c.expected)}\nactual:   ${JSON.stringify(c.actual)}`}
              </pre>
            )}
          </li>
        ))}
      </ul>
    </>
  );
}
