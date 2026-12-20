"use client";
import { useActionState } from "react";
import { login, signup } from "./actions";

export default function LoginPage() {
  const [loginErr, loginAction, loginPending] = useActionState(login, null);
  const [signupMsg, signupAction, signupPending] = useActionState(signup, null);
  const pending = loginPending || signupPending;
  return (
    <main className="mx-auto w-full max-w-sm p-6 mt-16">
      <h1 className="text-2xl font-bold mb-6">OJ Grader</h1>
      <form className="flex flex-col gap-3">
        <input name="email" type="text" required minLength={3} maxLength={64} placeholder="username" autoComplete="username"
          autoCapitalize="none" spellCheck={false}
          className="border rounded px-3 py-2 bg-transparent" />
        <input name="password" type="password" required minLength={6} placeholder="รหัสผ่าน (อย่างน้อย 6 ตัว)"
          autoComplete="current-password" className="border rounded px-3 py-2 bg-transparent" />
        <button formAction={loginAction} disabled={pending}
          className="bg-blue-600 text-white rounded px-3 py-2 disabled:opacity-50">เข้าสู่ระบบ</button>
        <button formAction={signupAction} disabled={pending}
          className="border rounded px-3 py-2 disabled:opacity-50">สมัครสมาชิก</button>
        {(loginErr || signupMsg) && <p className="text-sm text-red-600" role="alert">{loginErr ?? signupMsg}</p>}
      </form>
    </main>
  );
}
