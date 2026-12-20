"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { useState } from "react";

export type SideProblem = { code: string; title: string; state: "ac" | "part" | "" };

function group(code: string) {
  const k = code.split("_")[0];
  const m = /^W(\d+)$/.exec(k);
  return { key: k, label: m ? `Week ${Number(m[1])}` : k, no: code.split("_")[1] ?? code };
}

export default function Sidebar({ problems }: { problems: SideProblem[] }) {
  const path = decodeURIComponent(usePathname());
  const [q, setQ] = useState("");
  const needle = q.trim().toLowerCase();
  const groups = new Map<string, { label: string; items: (SideProblem & { no: string })[] }>();
  for (const p of problems) {
    const g = group(p.code);
    if (needle && !`${g.label} ${p.code} ${p.title}`.toLowerCase().includes(needle)) continue;
    if (!groups.has(g.key)) groups.set(g.key, { label: g.label, items: [] });
    groups.get(g.key)!.items.push({ ...p, no: g.no });
  }
  const done = problems.filter((p) => p.state === "ac").length;
  return (
    <aside className="side">
      <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="ค้นหาโจทย์ เช่น week 4, factorial"
        autoComplete="off" />
      <div className="stat">ผ่านแล้ว {done} / {problems.length} ข้อ</div>
      <div className="list">
        {[...groups.entries()].map(([k, g]) => {
          const n = g.items.filter((p) => p.state === "ac").length;
          return (
            <details key={k} open={!!needle || g.items.some((p) => path === `/problems/${p.code}`) || undefined}>
              <summary>{g.label}<span className="n">{n}/{g.items.length}</span></summary>
              {g.items.map((p) => (
                <Link key={p.code} href={`/problems/${p.code}`}
                  className={`item ${path === `/problems/${p.code}` ? "sel" : ""}`}>
                  <span className={`dot ${p.state}`} />
                  <span className="no">{p.no}</span>
                  <span className="t">{p.title}</span>
                </Link>
              ))}
            </details>
          );
        })}
        {groups.size === 0 && <div className="empty">ไม่พบโจทย์</div>}
      </div>
    </aside>
  );
}
