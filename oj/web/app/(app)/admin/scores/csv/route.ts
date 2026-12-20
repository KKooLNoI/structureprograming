import { loadScoreboard } from "@/lib/scoreboard";
import { toCsv } from "@/lib/csv";

export async function GET() {
  const { codes, list } = await loadScoreboard(); // ไม่ใช่แอดมิน -> 404 (requireAdmin)
  const rows: unknown[][] = [["rank", "name", "email", ...codes, "total"]];
  list.forEach((u, i) => rows.push([i + 1, u.name, u.email, ...codes.map((c) => u.scores.get(c) ?? ""), u.total]));
  return new Response(toCsv(rows), {
    headers: {
      "Content-Type": "text/csv; charset=utf-8",
      "Content-Disposition": 'attachment; filename="scores.csv"',
    },
  });
}
