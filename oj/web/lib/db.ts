import { Pool } from "pg";

// pool เดียวต่อ process (กัน dev hot-reload สร้างซ้ำ)
const g = globalThis as unknown as { __pool?: Pool };
export const pool: Pool = (g.__pool ??= new Pool({ connectionString: process.env.DATABASE_URL, max: 10 }));

export async function query<T = Record<string, unknown>>(text: string, params: unknown[] = []): Promise<T[]> {
  const r = await pool.query(text, params);
  return r.rows as T[];
}

export async function one<T = Record<string, unknown>>(text: string, params: unknown[] = []): Promise<T | null> {
  return (await query<T>(text, params))[0] ?? null;
}
