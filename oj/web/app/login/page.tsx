"use client";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import { Suspense } from "react";
import { useActionState } from "react";
import { login } from "./actions";

function LoginForm() {
  const [err, action, pending] = useActionState(login, null);
  const registered = useSearchParams().get("registered");
  return (
    <div className="authwrap"><main className="auth">
      <h1>OJ Grader</h1>
      <p className="lead">เข้าสู่ระบบ · ระบบตรวจโค้ดอัตโนมัติ</p>
      {registered && (
        <p className="ok" role="status">สมัครสำเร็จแล้ว กรุณาเข้าสู่ระบบ</p>
      )}
      <form action={action}>
        <input name="email" type="text" required minLength={3} maxLength={64} placeholder="username"
          autoComplete="username" autoCapitalize="none" spellCheck={false}
          />
        <input name="password" type="password" required minLength={6} placeholder="รหัสผ่าน"
          autoComplete="current-password" />
        <button disabled={pending} className="go">เข้าสู่ระบบ</button>
        {err && <p className="err" role="alert">{err}</p>}
      </form>
      <p className="alt">ยังไม่มีบัญชี? <Link href="/signup">สมัครสมาชิก</Link></p>
    </main></div>
  );
}

export default function LoginPage() {
  return <Suspense><LoginForm /></Suspense>;
}
