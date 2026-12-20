"use server";
import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { LANGS, requireAdmin } from "@/lib/admin";
import { one, pool, query } from "@/lib/db";
import SEED_SQL from "@/lib/seed-sql";

function problemFields(form: FormData) {
  const language = String(form.get("language"));
  if (!(LANGS as readonly string[]).includes(language)) throw new Error("ภาษาไม่ถูกต้อง");
  const compare = String(form.get("compare_mode"));
  if (!["exact", "unordered", "tokens", "float"].includes(compare)) throw new Error("โหมดเทียบ output ไม่ถูกต้อง");
  const idents = (k: string) => {
    const list = String(form.get(k) ?? "").split(",").map((x) => x.trim()).filter(Boolean);
    if (list.some((x) => !/^[A-Za-z_][A-Za-z0-9_]{0,63}$/.test(x))) throw new Error(`${k}: ใช้ได้เฉพาะชื่อตัวแปร/ฟังก์ชันภาษา C`);
    return list;
  };
  const int = (k: string, min: number, max: number) => {
    const v = Number(form.get(k));
    if (!Number.isFinite(v) || v < min || v > max) throw new Error(`${k} ไม่ถูกต้อง`);
    return v;
  };
  return {
    title: String(form.get("title")).trim(),
    language,
    compare_mode: compare,
    time_limit_ms: int("time_limit_ms", 100, 10000),
    memory_limit_mb: int("memory_limit_mb", 16, 512),
    max_score: int("max_score", 1, 10000),
    statement: String(form.get("statement") ?? ""),
    require_fns: idents("require"),
    forbid_kw: idents("forbid"),
  };
}

export async function createProblem(form: FormData) {
  await requireAdmin();
  const code = String(form.get("code")).trim();
  if (!/^[A-Za-z0-9_]{1,32}$/.test(code)) throw new Error("รหัสโจทย์ใช้ได้เฉพาะ A-Z a-z 0-9 _");
  const f = problemFields(form);
  const row = await one<{ id: number }>(
    `insert into problems (code,title,language,compare_mode,time_limit_ms,memory_limit_mb,max_score,statement,require_fns,forbid_kw)
     values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10) returning id`,
    [code, f.title, f.language, f.compare_mode, f.time_limit_ms, f.memory_limit_mb, f.max_score, f.statement,
     f.require_fns, f.forbid_kw]);
  redirect(`/admin/problems/${row!.id}`);
}

export async function updateProblem(id: number, form: FormData) {
  await requireAdmin();
  const f = problemFields(form);
  await query(
    `update problems set title=$2, language=$3, compare_mode=$4, time_limit_ms=$5, memory_limit_mb=$6,
            max_score=$7, statement=$8, require_fns=$9, forbid_kw=$10 where id=$1`,
    [id, f.title, f.language, f.compare_mode, f.time_limit_ms, f.memory_limit_mb, f.max_score, f.statement,
     f.require_fns, f.forbid_kw]);
  revalidatePath(`/admin/problems/${id}`);
}

export async function addTestCase(problemId: number, form: FormData) {
  await requireAdmin();
  const weight = Number(form.get("weight"));
  await query(
    `insert into test_cases (problem_id, n, input, expected_output, weight, is_hidden)
     select $1, coalesce(max(n), 0) + 1, $2, $3, $4, $5 from test_cases where problem_id = $1`,
    [problemId, String(form.get("input") ?? ""), String(form.get("expected_output") ?? ""),
     Number.isInteger(weight) && weight > 0 ? weight : 1, form.get("is_hidden") === "on"]);
  revalidatePath(`/admin/problems/${problemId}`);
}

export async function removeTestCase(problemId: number, caseId: number) {
  await requireAdmin();
  await query("delete from test_cases where id = $1 and problem_id = $2", [caseId, problemId]);
  revalidatePath(`/admin/problems/${problemId}`);
}

// ตั้ง submission กลับเป็น pending ให้ worker ตรวจใหม่
export async function rejudge(args: { problem?: number; submission?: number }) {
  await requireAdmin();
  if (args.problem == null && args.submission == null) throw new Error("ระบุโจทย์หรือ submission");
  await query(
    `update submissions set status='pending', score=0, detail_json=null, started_at=null
     where ($1::bigint is not null and id = $1) or ($2::bigint is not null and problem_id = $2)`,
    [args.submission ?? null, args.problem ?? null]);
  revalidatePath("/submissions");
  if (args.submission) revalidatePath(`/submissions/${args.submission}`);
}

// แอดมินกดครั้งเดียวเพื่อโหลดโจทย์ตั้งต้น (upsert ตาม code ปลอดภัยถ้ากดซ้ำ)
export async function loadStarterProblems() {
  await requireAdmin();
  try {
    await pool.query(SEED_SQL);
  } catch (e) {
    console.error("loadStarterProblems failed", e);
    redirect(`/admin/problems?error=${encodeURIComponent(String((e as Error).message).slice(0, 200))}`);
  }
  revalidatePath("/", "layout");
  redirect("/admin/problems?loaded=1");
}
