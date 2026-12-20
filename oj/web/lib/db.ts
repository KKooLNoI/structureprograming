import { Pool, type PoolConfig } from "pg";

// PGSSL: "require" = เข้ารหัสและตรวจใบรับรอง · "no-verify" = เข้ารหัสแต่ไม่ตรวจใบรับรอง (Supabase) · ว่าง/off = ไม่ใช้ SSL
function ssl(): PoolConfig["ssl"] {
  const m = (process.env.PGSSL ?? "").toLowerCase();
  if (m === "require") return true;
  if (m === "no-verify") return { rejectUnauthorized: false };
  return undefined;
}

// pool เดียวต่อ process (กัน dev hot-reload สร้างซ้ำ); บน serverless ตั้ง PG_POOL_MAX=1 หรือ 2
const g = globalThis as unknown as { __pool?: Pool };
export const pool: Pool = (g.__pool ??= new Pool({
  connectionString: process.env.DATABASE_URL,
  max: Number(process.env.PG_POOL_MAX) || 10,
  ssl: ssl(),
}));

export async function query<T = Record<string, unknown>>(text: string, params: unknown[] = []): Promise<T[]> {
  const r = await pool.query(text, params);
  return r.rows as T[];
}

export async function one<T = Record<string, unknown>>(text: string, params: unknown[] = []): Promise<T | null> {
  return (await query<T>(text, params))[0] ?? null;
}
