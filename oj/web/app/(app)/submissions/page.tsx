import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { STATUS_LABEL } from "@/lib/status";

export default async function SubmissionsPage() {
  const supabase = await createClient();
  const { data } = await supabase
    .from("submissions")
    .select("id,status,score,created_at,detail_json,problems(code,title,max_score)")
    .order("created_at", { ascending: false })
    .limit(100);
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
            {(data ?? []).map((s) => {
              const p = s.problems as unknown as { code: string; max_score: number } | null;
              const d = s.detail_json as { passed?: number; total?: number } | null;
              return (
                <tr key={s.id} className="border-b">
                  <td className="py-1 pr-3"><Link className="underline" href={`/submissions/${s.id}`}>{s.id}</Link></td>
                  <td className="pr-3 font-mono">{p?.code}</td>
                  <td className="pr-3">{STATUS_LABEL[s.status] ?? s.status}</td>
                  <td className="pr-3 text-right">{d?.total ? `${d.passed}/${d.total}` : "-"}</td>
                  <td className="pr-3 text-right">{s.score}/{p?.max_score}</td>
                  <td>{new Date(s.created_at).toLocaleString("th-TH", { timeZone: "Asia/Bangkok" })}</td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
    </>
  );
}
