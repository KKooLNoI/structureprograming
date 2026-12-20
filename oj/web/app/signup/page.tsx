"use client";
import Link from "next/link";
import { useActionState } from "react";
import { signup } from "../login/actions";

export default function SignupPage() {
  const [err, action, pending] = useActionState(signup, null);
  return (
    <div className="authwrap"><main className="auth">
      <h1>OJ Grader</h1>
      <p className="lead">สมัครสมาชิก · สร้างบัญชีด้วย username และรหัสผ่าน</p>
      <form action={action}>
        <input name="email" type="text" required minLength={3} maxLength={64} placeholder="username (a-z 0-9 _ . -)"
          autoComplete="username" autoCapitalize="none" spellCheck={false}
          />
        <input name="password" type="password" required minLength={6} placeholder="รหัสผ่าน (อย่างน้อย 6 ตัว)"
          autoComplete="new-password" />
        <button disabled={pending} className="go">สมัครสมาชิก</button>
        {err && <p className="err" role="alert">{err}</p>}
      </form>
      <p className="alt">มีบัญชีแล้ว? <Link href="/login">เข้าสู่ระบบ</Link></p>
    </main></div>
  );
}
