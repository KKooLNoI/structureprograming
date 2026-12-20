"use client";
import { useRouter } from "next/navigation";
import { useEffect } from "react";

// รีเฟรชหน้าทุก 2 วินาทีจนกว่างานจะตรวจเสร็จ
export default function AutoRefresh() {
  const router = useRouter();
  useEffect(() => {
    const t = setInterval(() => router.refresh(), 2000);
    return () => clearInterval(t);
  }, [router]);
  return <p className="text-sm opacity-70">กำลังรอตรวจ...</p>;
}
