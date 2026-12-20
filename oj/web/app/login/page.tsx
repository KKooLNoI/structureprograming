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
    <main className="mx-auto w-full max-w-sm p-6 mt-16">
      <h1 className="text-2xl font-bold mb-6">OJ Grader · เข้าสู่ระบบ</h1>
      {registered && (
        <p className="text-sm text-green-700 mb-3" role="status">สมัครสำเร็จแล้ว กรุณาเข้าสู่ระบบ</p>
      )}
      <form action={action} className="flex flex-col gap-3">
        <input name="email" type="text" required minLength={3} maxLength={64} placeholder="username"
          autoComplete="username" autoCapitalize="none" spellCheck={false}
          className="border rounded px-3 py-2 bg-transparent" />
        <input name="password" type="password" required minLength={6} placeholder="รหัสผ่าน"
          autoComplete="current-password" className="border rounded px-3 py-2 bg-transparent" />
        <button disabled={pending} className="bg-blue-600 text-white rounded px-3 py-2 disabled:opacity-50">เข้าสู่ระบบ</button>
        {err && <p className="text-sm text-red-600" role="alert">{err}</p>}
      </form>
      <p className="text-sm mt-4">ยังไม่มีบัญชี? <Link href="/signup" className="underline">สมัครสมาชิก</Link></p>
    </main>
  );
}

export default function LoginPage() {
  return <Suspense><LoginForm /></Suspense>;
}
