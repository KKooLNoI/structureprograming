import { query } from "@/lib/db";

export type ScoreRow = { problem_id: number; code: string; title: string; max_score: number;
  best_score: number | null; last_score: number | null; attempts: number };

// คะแนนล่าสุด/สูงสุดต่อโจทย์ของผู้ใช้คนเดียว
export function myScores(userId: string) {
  return query<ScoreRow>(
    `select p.id as problem_id, p.code, p.title, p.max_score::float8 as max_score,
            (max(s.score) filter (where s.status in ('done','compile_error')))::float8 as best_score,
            ((array_agg(s.score order by s.created_at desc) filter (where s.status in ('done','compile_error')))[1])::float8 as last_score,
            count(s.id)::int as attempts
     from problems p left join submissions s on s.problem_id = p.id and s.user_id = $1
     group by p.id order by p.code`, [userId]);
}
