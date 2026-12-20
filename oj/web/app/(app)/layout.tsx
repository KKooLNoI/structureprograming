import Link from "next/link";
import Sidebar, { type SideProblem } from "@/components/Sidebar";
import { logout } from "@/app/login/actions";
import { isAdmin } from "@/lib/admin";
import { requireUser } from "@/lib/auth";
import { myScores } from "@/lib/queries";
import { query } from "@/lib/db";

export default async function AppLayout({ children }: LayoutProps<"/">) {
  const user = await requireUser(); // cookie หมดอายุ/ไม่ถูกต้อง -> กลับไปหน้า login
  const admin = await isAdmin();
  const [rows, probs] = await Promise.all([
    myScores(user.id),
    query<{ code: string; title: string }>("select code, title from problems order by code"),
  ]);
  const sc = new Map(rows.map((r) => [r.code, r]));
  const problems: SideProblem[] = probs.map((p) => {
    const s = sc.get(p.code);
    const best = s?.best_score ?? 0;
    return { code: p.code, title: p.title, state: best > 0 && best >= (s?.max_score ?? 100) ? "ac" : best > 0 || (s?.attempts ?? 0) > 0 ? "part" : "" };
  });
  return (
    <div className="shell">
      <header className="top">
        <Link href="/" className="brand">OJ Grader</Link>
        <span className="sub">Structured Programming</span>
        <span className="sp" />
        <Link href="/score">Score</Link>
        <Link href="/submissions">Submissions</Link>
        {admin && <Link href="/admin/problems" className="adm">Admin</Link>}
        <span className="sub">{user.display_name}</span>
        <form action={logout}><button className="ghost">ออกจากระบบ</button></form>
      </header>
      <div className="wrap">
        <Sidebar problems={problems} />
        <main className="mainpane">{children}</main>
      </div>
    </div>
  );
}
