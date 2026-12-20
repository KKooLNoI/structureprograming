import { loadScoreboard } from "@/lib/scoreboard";

export default async function AdminScores() {
  const { codes, list } = await loadScoreboard();
  return (
    <>
      <div className="flex items-center mb-3">
        <h1 className="text-xl font-bold">คะแนนรวม</h1>
        <a href="/admin/scores/csv" className="ml-auto underline text-sm">Export CSV</a>
      </div>
      <div className="overflow-x-auto">
        <table className="w-full text-sm">
          <thead><tr className="text-left border-b">
            <th className="py-1 pr-3">#</th><th className="pr-3">ผู้ใช้</th>
            {codes.map((c) => <th key={c} className="pr-3 text-right font-mono">{c}</th>)}
            <th className="text-right">รวม</th>
          </tr></thead>
          <tbody>
            {list.map((u, i) => (
              <tr key={u.email} className="border-b">
                <td className="py-1 pr-3">{i + 1}</td><td className="pr-3">{u.name} <span className="opacity-60">{u.email}</span></td>
                {codes.map((c) => <td key={c} className="pr-3 text-right">{u.scores.get(c) ?? "-"}</td>)}
                <td className="text-right font-bold">{u.total}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </>
  );
}
