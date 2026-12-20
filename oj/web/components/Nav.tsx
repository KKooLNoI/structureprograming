import Link from "next/link";
import { logout } from "@/app/login/actions";

export default function Nav() {
  return (
    <nav className="border-b px-4 py-3 flex flex-wrap gap-x-5 gap-y-1 items-center text-sm">
      <Link href="/" className="font-bold">OJ Grader</Link>
      <Link href="/">Problems</Link>
      <Link href="/score">Score</Link>
      <Link href="/submissions">Submissions</Link>
      <form action={logout} className="ml-auto">
        <button className="underline">Logout</button>
      </form>
    </nav>
  );
}
