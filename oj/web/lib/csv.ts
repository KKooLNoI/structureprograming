// escape CSV และกัน CSV/formula injection (เซลล์ที่ขึ้นต้นด้วย = + - @ จะถูกนำหน้าด้วย ')
export function csvCell(v: unknown): string {
  let s = v == null ? "" : String(v);
  if (/^[=+\-@\t\r]/.test(s)) s = "'" + s;
  return /[",\n\r]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
}

export function toCsv(rows: unknown[][]): string {
  return "\uFEFF" + rows.map((r) => r.map(csvCell).join(",")).join("\r\n") + "\r\n"; // BOM ให้ Excel อ่านไทยได้
}
