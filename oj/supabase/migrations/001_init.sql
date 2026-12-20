-- OJ grader schema + RLS (รันใน Supabase SQL editor หรือ `supabase db push`)

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);

create table public.problems (
  id bigint generated always as identity primary key,
  code text not null unique,                 -- เช่น W04_05
  title text not null,
  language text not null default 'C',
  time_limit_ms int not null default 1000,
  memory_limit_mb int not null default 64,
  max_score numeric not null default 100,
  statement text not null default ''
);

create table public.test_cases (
  id bigint generated always as identity primary key,
  problem_id bigint not null references public.problems(id) on delete cascade,
  n int not null,
  input text not null,
  expected_output text not null,
  weight int not null default 1,
  is_hidden boolean not null default false,
  unique (problem_id, n)
);

create table public.submissions (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  problem_id bigint not null references public.problems(id) on delete cascade,
  source_path text not null,
  status text not null default 'pending'
    check (status in ('pending','running','done','compile_error','error')),
  score numeric not null default 0,
  detail_json jsonb,
  created_at timestamptz not null default now(),
  started_at timestamptz
);
create index on public.submissions (status, created_at);
create index on public.submissions (user_id, problem_id, created_at desc);

-- ---------- RLS ----------
alter table public.profiles enable row level security;
alter table public.problems enable row level security;
alter table public.test_cases enable row level security;
alter table public.submissions enable row level security;

create policy "profile: own" on public.profiles for select to authenticated using (id = auth.uid());
create policy "profile: update own" on public.profiles for update to authenticated
  using (id = auth.uid()) with check (id = auth.uid());

create policy "problems: read" on public.problems for select to authenticated using (true);

-- test_cases: ไม่มี policy ใด ๆ => client อ่านไม่ได้เลย (เฉพาะ service_role ของ worker)

create policy "submissions: read own" on public.submissions for select to authenticated
  using (user_id = auth.uid());
-- ผู้ใช้สร้างได้เฉพาะแถว pending ของตัวเอง และแก้/ลบไม่ได้ (ไม่มี policy update/delete)
create policy "submissions: insert own pending" on public.submissions for insert to authenticated
  with check (user_id = auth.uid() and status = 'pending' and score = 0 and detail_json is null
              and source_path like auth.uid()::text || '/%');

-- สร้าง profile อัตโนมัติเมื่อสมัคร
create function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, display_name) values (new.id, split_part(new.email, '@', 1));
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------- worker: claim งาน 1 รายการแบบปลอดภัยเมื่อมีหลาย worker ----------
create function public.claim_submission() returns setof public.submissions
language sql security definer set search_path = public as $$
  update public.submissions s set status = 'running', started_at = now()
  where s.id = (
    select id from public.submissions
    where status = 'pending' or (status = 'running' and started_at < now() - interval '5 minutes')
    order by created_at
    for update skip locked limit 1)
  returning s.*;
$$;
revoke all on function public.claim_submission() from public, anon, authenticated;
grant execute on function public.claim_submission() to service_role;

-- ---------- คะแนนรวม: ล่าสุด/สูงสุดต่อโจทย์ (เคารพ RLS ของผู้เรียก) ----------
create view public.my_scores with (security_invoker = true) as
select p.id as problem_id, p.code, p.title, p.max_score,
       max(s.score) filter (where s.status in ('done','compile_error')) as best_score,
       (array_agg(s.score order by s.created_at desc)
          filter (where s.status in ('done','compile_error')))[1] as last_score,
       count(s.id) as attempts
from public.problems p
left join public.submissions s on s.problem_id = p.id
group by p.id;
grant select on public.my_scores to authenticated;

-- ---------- Storage: bucket ส่วนตัว, อัปโหลดได้เฉพาะโฟลเดอร์ของตัวเอง ----------
insert into storage.buckets (id, name, public, file_size_limit)
values ('submissions', 'submissions', false, 102400)
on conflict (id) do nothing;

create policy "storage: upload own folder" on storage.objects for insert to authenticated
  with check (bucket_id = 'submissions' and (storage.foldername(name))[1] = auth.uid()::text
              and name ~ '\.(c)$');
create policy "storage: read own" on storage.objects for select to authenticated
  using (bucket_id = 'submissions' and (storage.foldername(name))[1] = auth.uid()::text);
