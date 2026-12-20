import { NextResponse, type NextRequest } from "next/server";

// ด่านแรก: ไม่มี cookie session -> ไปหน้า login (การตรวจจริงทำใน getUser/requireUser ฝั่งเซิร์ฟเวอร์)
export function proxy(request: NextRequest) {
  const has = request.cookies.has("oj_session");
  const { pathname } = request.nextUrl;
  if (!has && pathname.startsWith("/api/")) {
    return NextResponse.json({ error: "ยังไม่ได้เข้าสู่ระบบ" }, { status: 401 });
  }
  if (!has && !pathname.startsWith("/login") && !pathname.startsWith("/signup")) {
    return NextResponse.redirect(new URL("/login", request.url));
  }
  return NextResponse.next();
}

export const config = {
  matcher: ["/((?!_next/static|_next/image|favicon.ico).*)"],
};
