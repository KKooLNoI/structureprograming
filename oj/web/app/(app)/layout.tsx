import Nav from "@/components/Nav";
import { requireUser } from "@/lib/auth";

export default async function AppLayout({ children }: LayoutProps<"/">) {
  await requireUser(); // cookie หมดอายุ/ไม่ถูกต้อง -> กลับไปหน้า login
  return (
    <>
      <Nav />
      <div className="mx-auto w-full max-w-4xl p-4 flex-1">{children}</div>
    </>
  );
}
