"use client";
import { useRef, useState } from "react";
import { useRouter } from "next/navigation";

const TEMPLATES: Record<string, string> = {
  C: "#include <stdio.h>\n\nint main(void) {\n    \n    return 0;\n}\n",
  Python: "",
  SQL: "select 1;\n",
};

export default function SubmitEditor({ problemId, code, language, ext }:
  { problemId: number; code: string; language: string; ext: string }) {
  const router = useRouter();
  const key = `code:${code}`;
  const [src, setSrc] = useState(() => (typeof window === "undefined" ? null : localStorage.getItem(key)) ?? TEMPLATES[language] ?? "");
  const [msg, setMsg] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [over, setOver] = useState(false);
  const gutter = useRef<HTMLPreElement>(null);
  const file = useRef<HTMLInputElement>(null);
  const lines = Array.from({ length: src.split("\n").length }, (_, i) => i + 1).join("\n");
  const set = (v: string) => { setSrc(v); localStorage.setItem(key, v); };

  async function submit() {
    setBusy(true); setMsg(null);
    const fd = new FormData();
    fd.set("problemId", String(problemId));
    fd.set("file", new File([src], `main${ext}`, { type: "text/plain" }));
    const res = await fetch("/api/submit", { method: "POST", body: fd });
    const body = await res.json().catch(() => ({}));
    setBusy(false);
    if (!res.ok) return setMsg(body.error ?? "ส่งไม่สำเร็จ");
    router.push(`/submissions/${body.id}`);
  }
  function load(f?: File) { if (f) f.text().then(set); }

  return (
    <div className="card">
      <div className={`drop ${over ? "over" : ""}`}
        onClick={() => file.current?.click()}
        onDragOver={(e) => { e.preventDefault(); setOver(true); }}
        onDragLeave={() => setOver(false)}
        onDrop={(e) => { e.preventDefault(); setOver(false); load(e.dataTransfer.files[0]); }}>
        ลากไฟล์ <b>{ext}</b> มาวางที่นี่ หรือคลิกเพื่อเลือกไฟล์
      </div>
      <input ref={file} type="file" accept={ext} hidden onChange={(e) => load(e.target.files?.[0])} />
      <div className="editor">
        <pre className="gutter" ref={gutter}>{lines}</pre>
        <textarea value={src} spellCheck={false} wrap="off" onChange={(e) => set(e.target.value)}
          onScroll={(e) => { if (gutter.current) gutter.current.scrollTop = e.currentTarget.scrollTop; }}
          onKeyDown={(e) => {
            const t = e.currentTarget;
            if (e.key === "Tab") { e.preventDefault(); t.setRangeText("    ", t.selectionStart, t.selectionEnd, "end"); set(t.value); }
            else if ((e.ctrlKey || e.metaKey) && e.key === "Enter") { e.preventDefault(); submit(); }
          }}
          placeholder={`เขียนหรือวางโค้ด ${language} ที่นี่ แล้วกด ส่งตรวจ (Ctrl+Enter)`} />
      </div>
      <div className="row">
        <button className="go" onClick={submit} disabled={busy || !src.trim()}>{busy ? "กำลังส่ง…" : "ส่งตรวจ"}</button>
        <button className="ghost" onClick={() => set(TEMPLATES[language] ?? "")}>ล้างโค้ด</button>
        {msg && <span className="text-sm" style={{ color: "var(--bad)" }} role="alert">{msg}</span>}
      </div>
    </div>
  );
}
