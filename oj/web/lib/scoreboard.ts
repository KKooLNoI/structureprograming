import { requireAdmin } from "@/lib/admin";

type Row = { user_id: string; email: string; display_name: string | null; problem_code: string; best_score: number | null };

// pivot: หนึ่งแถวต่อผู้ใช้ คอลัมน์ต่อโจทย์ + รวม
export async function loadScoreboard() {
  const supabase = await requireAdmin();
  const { data, error } = await supabase.rpc("admin_scores");
  if (error) throw new Error(error.message);
  const rows = (data ?? []) as Row[];
  const codes = [...new Set(rows.map((r) => r.problem_code))].sort();
  const users = new Map<string, { email: string; name: string; scores: Map<string, number>; total: number }>();
  for (const r of rows) {
    const u = users.get(r.user_id) ?? { email: r.email, name: r.display_name ?? "", scores: new Map(), total: 0 };
    const s = Number(r.best_score ?? 0);
    u.scores.set(r.problem_code, s);
    u.total += s;
    users.set(r.user_id, u);
  }
  const list = [...users.values()].sort((a, b) => b.total - a.total);
  return { codes, list };
}
