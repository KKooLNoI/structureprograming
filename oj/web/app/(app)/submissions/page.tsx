import Link from "next/link";
import { requireUser } from "@/lib/auth";
import { query } from "@/lib/db";
import { STATUS_LABEL } from "@/lib/status";

type Row = { id: number; status: string; score: number; created_at: Date; passed: number | null; total: number | null;
  code: string; max_score: number; rules: number };

export default async function SubmissionsPage() {
  const user = await requireUser();
  const rows = await query<Row>(
    `select s.id, s.status, s.score::float8 as score, s.created_at,
            (s.detail_json->>'passed')::int as passed, (s.detail_json->>'total')::int as total,
            coalesce(jsonb_array_length(s.detail_json->'static'), 0) as rules,
            p.code, p.max_score::float8 as max_score
     from submissions s join problems p on p.id = s.problem_id
     where s.user_id = $1 order by s.created_at desc limit 100`, [user.id]);
  return (
    <>
      <h1 className="text-xl font-bold mb-3">Submissions</h1>
      <div className="overflow-x-auto">
        <table className="w-full text-sm">
          <thead><tr className="text-left border-b">
            <th className="py-1 pr-3">#</th><th className="pr-3">โจทย์</th><th className="pr-3">สถานะ</th>
            <th className="pr-3 text-right">ผ่าน</th><th className="pr-3 text-right">คะแนน</th><th>เวลา</th>
          </tr></thead>
          <tbody>
            {rows.map((s) => (
              <tr key={s.id} className="border-b">
                <td className="py-1 pr-3"><Link className="underline" href={`/submissions/${s.id}`}>{s.id}</Link></td>
                <td className="pr-3 font-mono">{s.code}</td>
                <td className="pr-3">{STATUS_LABEL[s.status] ?? s.status}{s.rules > 0 && <span className="text-amber-600"> · ผิดกฎ</span>}</td>
                <td className="pr-3 text-right">{s.total ? `${s.passed}/${s.total}` : "-"}</td>
                <td className="pr-3 text-right">{s.score}/{s.max_score}</td>
                <td>{s.created_at.toLocaleString("th-TH", { timeZone: "Asia/Bangkok" })}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </>
  );
}
