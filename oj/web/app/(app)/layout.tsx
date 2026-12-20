import Nav from "@/components/Nav";

export default function AppLayout({ children }: LayoutProps<"/">) {
  return (
    <>
      <Nav />
      <div className="mx-auto w-full max-w-4xl p-4 flex-1">{children}</div>
    </>
  );
}
