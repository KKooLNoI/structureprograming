-- เฟส 3: แอดมิน, หลายภาษา (C/Python/SQL), rejudge, คะแนนรวมทั้งระบบ

alter table public.profiles add column is_admin boolean not null default false;
alter table public.problems add column compare_mode text not null default 'exact'
  check (compare_mode in ('exact','unordered'));
alter table public.problems add constraint problems_language_chk check (language in ('C','Python','SQL'));

-- ผู้ใช้แก้ได้เฉพาะ display_name (กัน self-promote เป็นแอดมิน)
revoke update on public.profiles from authenticated;
grant update (display_name) on public.profiles to authenticated;

create function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((select is_admin from public.profiles where id = auth.uid()), false);
$$;
grant execute on function public.is_admin() to authenticated;

-- แอดมิน: จัดการโจทย์/test case (test_cases อ่านได้เฉพาะแอดมิน) และเห็น submission ทั้งหมด
create policy "problems: admin write" on public.problems for all to authenticated
  using (public.is_admin()) with check (public.is_admin());
create policy "test_cases: admin all" on public.test_cases for all to authenticated
  using (public.is_admin()) with check (public.is_admin());
create policy "submissions: admin read" on public.submissions for select to authenticated
  using (public.is_admin());
create policy "profiles: admin read" on public.profiles for select to authenticated
  using (public.is_admin());

-- รองรับไฟล์ .c / .py / .sql
drop policy "storage: upload own folder" on storage.objects;
create policy "storage: upload own folder" on storage.objects for insert to authenticated
  with check (bucket_id = 'submissions' and (storage.foldername(name))[1] = auth.uid()::text
              and name ~ '\.(c|py|sql)$');

-- Rejudge: ตั้งกลับเป็น pending ให้ worker ตรวจใหม่ (เฉพาะแอดมิน) คืนจำนวนที่ตั้งใหม่
create function public.rejudge(p_problem bigint default null, p_submission bigint default null)
returns int language plpgsql security definer set search_path = public as $$
declare n int;
begin
  if not public.is_admin() then raise exception 'admin only' using errcode = '42501'; end if;
  if p_problem is null and p_submission is null then raise exception 'specify problem or submission'; end if;
  update public.submissions
     set status = 'pending', score = 0, detail_json = null, started_at = null
   where (p_submission is not null and id = p_submission)
      or (p_problem is not null and problem_id = p_problem);
  get diagnostics n = row_count;
  return n;
end $$;
revoke all on function public.rejudge(bigint, bigint) from public, anon;
grant execute on function public.rejudge(bigint, bigint) to authenticated;

-- ตารางคะแนนรวมทุกคน (คะแนนสูงสุดต่อโจทย์) เฉพาะแอดมิน
create function public.admin_scores()
returns table (user_id uuid, email text, display_name text, problem_code text, best_score numeric, attempts bigint)
language plpgsql stable security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'admin only' using errcode = '42501'; end if;
  return query
    select u.id, u.email::text, pr.display_name, p.code,
           max(s.score) filter (where s.status in ('done','compile_error')),
           count(s.id)
    from auth.users u
    join public.profiles pr on pr.id = u.id
    join public.submissions s on s.user_id = u.id
    join public.problems p on p.id = s.problem_id
    group by u.id, u.email, pr.display_name, p.code;
end $$;
revoke all on function public.admin_scores() from public, anon;
grant execute on function public.admin_scores() to authenticated;
