"use client";
import Link from "next/link";
import { useActionState } from "react";
import { signup } from "../login/actions";

export default function SignupPage() {
  const [err, action, pending] = useActionState(signup, null);
  return (
    <main className="mx-auto w-full max-w-sm p-6 mt-16">
      <h1 className="text-2xl font-bold mb-6">OJ Grader · สมัครสมาชิก</h1>
      <form action={action} className="flex flex-col gap-3">
        <input name="email" type="text" required minLength={3} maxLength={64} placeholder="username (a-z 0-9 _ . -)"
          autoComplete="username" autoCapitalize="none" spellCheck={false}
          className="border rounded px-3 py-2 bg-transparent" />
        <input name="password" type="password" required minLength={6} placeholder="รหัสผ่าน (อย่างน้อย 6 ตัว)"
          autoComplete="new-password" className="border rounded px-3 py-2 bg-transparent" />
        <button disabled={pending} className="bg-blue-600 text-white rounded px-3 py-2 disabled:opacity-50">สมัครสมาชิก</button>
        {err && <p className="text-sm text-red-600" role="alert">{err}</p>}
      </form>
      <p className="text-sm mt-4">มีบัญชีแล้ว? <Link href="/login" className="underline">เข้าสู่ระบบ</Link></p>
    </main>
  );
}
