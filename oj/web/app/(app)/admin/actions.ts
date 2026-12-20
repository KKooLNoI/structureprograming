"use server";
import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { LANGS, requireAdmin } from "@/lib/admin";

function problemFields(form: FormData) {
  const language = String(form.get("language"));
  if (!(LANGS as readonly string[]).includes(language)) throw new Error("ภาษาไม่ถูกต้อง");
  const compare = String(form.get("compare_mode")) === "unordered" ? "unordered" : "exact";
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
  };
}

export async function createProblem(form: FormData) {
  const supabase = await requireAdmin();
  const code = String(form.get("code")).trim();
  if (!/^[A-Za-z0-9_]{1,32}$/.test(code)) throw new Error("รหัสโจทย์ใช้ได้เฉพาะ A-Z a-z 0-9 _");
  const { data, error } = await supabase.from("problems").insert({ code, ...problemFields(form) }).select("id").single();
  if (error) throw new Error(error.message);
  redirect(`/admin/problems/${data.id}`);
}

export async function updateProblem(id: number, form: FormData) {
  const supabase = await requireAdmin();
  const { error } = await supabase.from("problems").update(problemFields(form)).eq("id", id);
  if (error) throw new Error(error.message);
  revalidatePath(`/admin/problems/${id}`);
}

export async function addTestCase(problemId: number, form: FormData) {
  const supabase = await requireAdmin();
  const { data: last } = await supabase.from("test_cases").select("n").eq("problem_id", problemId)
    .order("n", { ascending: false }).limit(1);
  const weight = Number(form.get("weight"));
  const { error } = await supabase.from("test_cases").insert({
    problem_id: problemId,
    n: (last?.[0]?.n ?? 0) + 1,
    input: String(form.get("input") ?? ""),
    expected_output: String(form.get("expected_output") ?? ""),
    weight: Number.isInteger(weight) && weight > 0 ? weight : 1,
    is_hidden: form.get("is_hidden") === "on",
  });
  if (error) throw new Error(error.message);
  revalidatePath(`/admin/problems/${problemId}`);
}

export async function deleteTestCase(problemId: number, caseId: number) {
  const supabase = await requireAdmin();
  const { error } = await supabase.from("test_cases").delete().eq("id", caseId).eq("problem_id", problemId);
  if (error) throw new Error(error.message);
  revalidatePath(`/admin/problems/${problemId}`);
}

export async function rejudge(args: { problem?: number; submission?: number }) {
  const supabase = await requireAdmin();
  const { error } = await supabase.rpc("rejudge", {
    p_problem: args.problem ?? null,
    p_submission: args.submission ?? null,
  });
  if (error) throw new Error(error.message);
  revalidatePath("/submissions");
  if (args.submission) revalidatePath(`/submissions/${args.submission}`);
}
