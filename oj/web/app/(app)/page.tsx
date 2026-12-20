import { requireUser } from "@/lib/auth";

export default async function Home() {
  await requireUser();
  return <div className="empty">เลือกโจทย์จากรายการด้านซ้าย</div>;
}
