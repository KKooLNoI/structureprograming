"use client";
import { useRouter } from "next/navigation";
import { useState } from "react";

export default function SubmitForm({ problemId, ext }: { problemId: number; ext: string }) {
  const router = useRouter();
  const [file, setFile] = useState<File | null>(null);
  const [msg, setMsg] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function submit() {
    if (!file) return;
    setBusy(true);
    setMsg(null);
    const fd = new FormData();
    fd.set("problemId", String(problemId));
    fd.set("file", file);
    const res = await fetch("/api/submit", { method: "POST", body: fd });
    const body = await res.json().catch(() => ({}));
    setBusy(false);
    if (!res.ok) return setMsg(body.error ?? "ส่งไม่สำเร็จ");
    router.push(`/submissions/${body.id}`);
  }

  return (
    <div className="flex flex-wrap items-center gap-2">
      <input type="file" accept={ext} onChange={(e) => setFile(e.target.files?.[0] ?? null)}
        className="text-sm max-w-full" />
      <button onClick={submit} disabled={!file || busy}
        className="bg-blue-600 text-white rounded px-3 py-1 text-sm disabled:opacity-50">
        {busy ? "กำลังส่ง..." : "ส่ง"}
      </button>
      {msg && <span className="text-sm text-red-600" role="alert">{msg}</span>}
    </div>
  );
}
