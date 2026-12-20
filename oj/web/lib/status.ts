export const STATUS_LABEL: Record<string, string> = {
  pending: "รอตรวจ",
  running: "กำลังตรวจ",
  done: "ตรวจแล้ว",
  compile_error: "Compile Error",
  error: "ระบบผิดพลาด",
};

export const VERDICT_LABEL: Record<string, string> = {
  pass: "ผ่าน",
  fail: "ผิด (WA)",
  tle: "Time Limit",
  re: "Runtime Error",
  ole: "Output เกิน",
  mle: "Memory เกิน",
};
