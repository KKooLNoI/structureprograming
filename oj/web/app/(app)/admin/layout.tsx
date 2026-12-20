import Link from "next/link";
import { requireAdmin } from "@/lib/admin";

export default async function AdminLayout({ children }: LayoutProps<"/admin">) {
  await requireAdmin();
  return (
    <>
      <div className="flex gap-4 text-sm mb-4 border-b pb-2">
        <Link href="/admin/problems" className="underline">โจทย์</Link>
        <Link href="/admin/scores" className="underline">คะแนนรวม</Link>
      </div>
      {children}
    </>
  );
}
