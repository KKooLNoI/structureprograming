import { query } from "@/lib/db";
import { requireAdmin } from "@/lib/admin";

type Row = { user_id: string; email: string; display_name: string; problem_code: string; best_score: number | null };

// pivot: หนึ่งแถวต่อผู้ใช้ คอลัมน์ต่อโจทย์ + รวม (เฉพาะแอดมิน)
export async function loadScoreboard() {
  await requireAdmin();
  const rows = await query<Row>(
    `select u.id as user_id, u.email, u.display_name, p.code as problem_code,
            (max(s.score) filter (where s.status in ('done','compile_error')))::float8 as best_score
     from users u join submissions s on s.user_id = u.id join problems p on p.id = s.problem_id
     group by u.id, p.code`);
  const codes = [...new Set(rows.map((r) => r.problem_code))].sort();
  const users = new Map<string, { email: string; name: string; scores: Map<string, number>; total: number }>();
  for (const r of rows) {
    const u = users.get(r.user_id) ?? { email: r.email, name: r.display_name, scores: new Map(), total: 0 };
    const s = Number(r.best_score ?? 0);
    u.scores.set(r.problem_code, s);
    u.total += s;
    users.set(r.user_id, u);
  }
  return { codes, list: [...users.values()].sort((a, b) => b.total - a.total) };
}
