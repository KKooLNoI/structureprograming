import { requireUser } from "@/lib/auth";
import { query } from "@/lib/db";
import { myScores } from "@/lib/queries";
import { EXT } from "@/lib/admin";
import SubmitForm from "@/components/SubmitForm";

export default async function Home() {
  const user = await requireUser();
  const scores = await myScores(user.id);
  const problems = await query<{ id: number; code: string; title: string; language: string; statement: string }>(
    "select id, code, title, language, statement from problems order by code");
  const byId = new Map(scores.map((s) => [s.problem_id, s]));
  return (
    <ul className="flex flex-col gap-3">
      {problems.map((p) => {
        const s = byId.get(p.id);
        return (
          <li key={p.id} className="border rounded p-4">
            <div className="flex flex-wrap items-baseline gap-x-3">
              <span className="font-mono font-bold">{p.code}</span>
              <span>{p.title}</span>
              <span className="text-xs border rounded px-1">{p.language}</span>
              <span className="ml-auto text-sm">
                ล่าสุด {s?.last_score ?? "-"} · สูงสุด {s?.best_score ?? "-"} / {s?.max_score ?? 100}
              </span>
            </div>
            {p.statement && <pre className="whitespace-pre-wrap text-sm opacity-80 my-2 font-sans">{p.statement}</pre>}
            <SubmitForm problemId={p.id} ext={EXT[p.language]} />
          </li>
        );
      })}
      {problems.length === 0 && <p>ยังไม่มีโจทย์</p>}
    </ul>
  );
}
