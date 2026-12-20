import { LANGS } from "@/lib/admin";

type P = { code?: string; title?: string; language?: string; compare_mode?: string; time_limit_ms?: number;
  memory_limit_mb?: number; max_score?: number; statement?: string;
  require_fns?: string[]; forbid_kw?: string[] };

export default function ProblemForm({ action, p, button }: { action: (f: FormData) => Promise<void>; p?: P; button: string }) {
  const inp = "border rounded px-2 py-1 bg-transparent w-full";
  return (
    <form action={action} className="grid grid-cols-2 gap-3 text-sm">
      <label>รหัส
        <input name="code" required defaultValue={p?.code} readOnly={!!p?.code} pattern="[A-Za-z0-9_]{1,32}"
          className={inp + (p?.code ? " opacity-60" : "")} placeholder="W04_05" />
      </label>
      <label>ชื่อโจทย์<input name="title" required defaultValue={p?.title} className={inp} /></label>
      <label>ภาษา
        <select name="language" defaultValue={p?.language ?? "C"} className={inp}>
          {LANGS.map((l) => <option key={l}>{l}</option>)}
        </select>
      </label>
      <label>การเทียบ output
        <select name="compare_mode" defaultValue={p?.compare_mode ?? "exact"} className={inp}>
          <option value="exact">ตรงทุกบรรทัด (ตัดช่องว่างท้ายบรรทัด)</option>
          <option value="tokens">เทียบทีละคำ (ไม่สนช่องว่าง/ขึ้นบรรทัด)</option>
          <option value="float">ตัวเลขคลาดเคลื่อนได้ 1e-5 (float/double)</option>
          <option value="unordered">ไม่สนลำดับบรรทัด (เช่น SQL)</option>
        </select>
      </label>
      <label>Time limit (ms)<input name="time_limit_ms" type="number" defaultValue={p?.time_limit_ms ?? 1000} className={inp} /></label>
      <label>Memory (MB)<input name="memory_limit_mb" type="number" defaultValue={p?.memory_limit_mb ?? 64} className={inp} /></label>
      <label>คะแนนเต็ม<input name="max_score" type="number" defaultValue={p?.max_score ?? 100} className={inp} /></label>
      <span />
      <label>C: ต้องมีฟังก์ชัน (คั่นด้วย ,)
        <input name="require" defaultValue={p?.require_fns?.join(", ")} className={inp} placeholder="fx, maxArray" />
      </label>
      <label>C: ห้ามใช้คำ (คั่นด้วย ,)
        <input name="forbid" defaultValue={p?.forbid_kw?.join(", ")} className={inp} placeholder="for, while, do" />
      </label>
      <label className="col-span-2">โจทย์
        <textarea name="statement" rows={5} defaultValue={p?.statement} className={inp} />
      </label>
      <button className="col-span-2 bg-blue-600 text-white rounded px-3 py-2">{button}</button>
    </form>
  );
}
