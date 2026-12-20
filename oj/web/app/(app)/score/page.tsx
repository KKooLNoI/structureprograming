import { createClient } from "@/lib/supabase/server";

export default async function ScorePage() {
  const supabase = await createClient();
  const { data } = await supabase.from("my_scores").select("*").order("code");
  const rows = data ?? [];
  const total = rows.reduce((a, r) => a + Number(r.best_score ?? 0), 0);
  const max = rows.reduce((a, r) => a + Number(r.max_score), 0);
  return (
    <>
      <h1 className="text-xl font-bold mb-3">Score</h1>
      <div className="overflow-x-auto">
        <table className="w-full text-sm">
          <thead><tr className="text-left border-b">
            <th className="py-1 pr-3">โจทย์</th><th className="pr-3">ชื่อ</th>
            <th className="pr-3 text-right">ล่าสุด</th><th className="pr-3 text-right">สูงสุด</th>
            <th className="text-right">ครั้งที่ส่ง</th>
          </tr></thead>
          <tbody>
            {rows.map((r) => (
              <tr key={r.problem_id} className="border-b">
                <td className="py-1 pr-3 font-mono">{r.code}</td><td className="pr-3">{r.title}</td>
                <td className="pr-3 text-right">{r.last_score ?? "-"}</td>
                <td className="pr-3 text-right">{r.best_score ?? "-"}</td>
                <td className="text-right">{r.attempts}</td>
              </tr>
            ))}
          </tbody>
          <tfoot><tr className="font-bold">
            <td className="py-2" colSpan={3}>รวม (คะแนนสูงสุดต่อข้อ)</td>
            <td className="text-right" colSpan={2}>{total} / {max}</td>
          </tr></tfoot>
        </table>
      </div>
    </>
  );
}
