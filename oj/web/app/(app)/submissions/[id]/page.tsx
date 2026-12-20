import { notFound } from "next/navigation";
import { requireUser } from "@/lib/auth";
import { one } from "@/lib/db";
import AutoRefresh from "@/components/AutoRefresh";
import { rejudge } from "../../admin/actions";
import { STATUS_LABEL, VERDICT_LABEL } from "@/lib/status";

type Case = { n: number; verdict: string; ms: number; hidden: boolean; input?: string; expected?: string; actual?: string; stderr?: string };
type Detail = { cases?: Case[]; compile_log?: string; passed?: number; total?: number; static?: string[] };

export default async function SubmissionDetail({ params }: PageProps<"/submissions/[id]">) {
  const { id } = await params;
  const user = await requireUser();
  if (!/^\d+$/.test(id)) notFound();
  // เจ้าของเท่านั้น (แอดมินดูได้ทุกคน)
  const s = await one<{ id: number; status: string; score: number; detail_json: Detail | null;
    code: string; title: string; max_score: number }>(
    `select s.id, s.status, s.score::float8 as score, s.detail_json, p.code, p.title, p.max_score::float8 as max_score
     from submissions s join problems p on p.id = s.problem_id
     where s.id = $1 and ($2 or s.user_id = $3)`, [id, user.is_admin, user.id]);
  if (!s) notFound();
  const d = s.detail_json ?? {};
  const waiting = s.status === "pending" || s.status === "running";
  return (
    <>
      <h1 className="text-xl font-bold">#{s.id} · {s.code} {s.title}</h1>
      <p className="my-2">สถานะ: <b>{STATUS_LABEL[s.status]}</b> · คะแนน {s.score}/{s.max_score}
        {d.total ? ` · ผ่าน ${d.passed}/${d.total} test case` : ""}</p>
      {waiting && <AutoRefresh />}
      {user.is_admin && !waiting && (
        <form action={rejudge.bind(null, { submission: s.id })}>
          <button className="border rounded px-3 py-1 text-sm">Rejudge</button>
        </form>
      )}
      {(d.static?.length ?? 0) > 0 && (
        <div className="border border-amber-500 rounded p-3 my-2 text-sm" role="alert">
          <b>ผ่านทุก test แต่ผิดกฎของข้อนี้ จึงไม่ได้คะแนน</b>
          <ul className="list-disc ml-5">{d.static!.map((m) => <li key={m}>{m}</li>)}</ul>
        </div>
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
            {!c.hidden && c.verdict !== "pass" && (
              <pre className="mt-2 whitespace-pre-wrap font-mono text-xs">
{`input:    ${JSON.stringify(c.input)}\nexpected: ${JSON.stringify(c.expected)}\nactual:   ${JSON.stringify(c.actual)}${c.stderr ? `\nstderr:   ${JSON.stringify(c.stderr)}` : ""}`}
              </pre>
            )}
          </li>
        ))}
      </ul>
    </>
  );
}
