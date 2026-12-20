-- OJ grader บน PostgreSQL ล้วน (ไม่พึ่ง Supabase) · รันอัตโนมัติตอนสร้าง volume ครั้งแรก
-- สิทธิ์ทั้งหมดบังคับที่ฝั่งเว็บ (ทุก query ฝั่งผู้ใช้กรองด้วย user_id ของ session)

create extension if not exists pgcrypto;

create table users (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  password_hash text not null,
  display_name text not null,
  is_admin boolean not null default false,
  created_at timestamptz not null default now()
);

create table sessions (
  token_hash text primary key,               -- เก็บ sha256 ของ token ใน cookie
  user_id uuid not null references users(id) on delete cascade,
  expires_at timestamptz not null
);
create index on sessions (expires_at);

create table login_failures (               -- rate limit ตอน login/สมัคร (นับเฉพาะครั้งที่ล้มเหลว)
  id bigint generated always as identity primary key,
  kind text not null,                        -- 'login' | 'signup'
  email text,
  ip text,
  at timestamptz not null default now()
);
create index on login_failures (kind, email, at);
create index on login_failures (kind, ip, at);

create table problems (
  id bigint generated always as identity primary key,
  code text not null unique,                 -- เช่น W04_05
  title text not null,
  language text not null default 'C' check (language in ('C','Python','SQL')),
  compare_mode text not null default 'exact' check (compare_mode in ('exact','unordered','tokens','float')),
  require_fns text[] not null default '{}',   -- C: ต้องมีฟังก์ชันชื่อเหล่านี้
  forbid_kw text[] not null default '{}',     -- C: ห้ามใช้คำเหล่านี้ (เช่น for,while)
  time_limit_ms int not null default 1000,
  memory_limit_mb int not null default 64,
  max_score numeric not null default 100,
  statement text not null default ''
);

create table test_cases (
  id bigint generated always as identity primary key,
  problem_id bigint not null references problems(id) on delete cascade,
  n int not null,
  input text not null,
  expected_output text not null,
  weight int not null default 1,
  is_hidden boolean not null default false,
  unique (problem_id, n)
);

create table submissions (
  id bigint generated always as identity primary key,
  user_id uuid not null references users(id) on delete cascade,
  problem_id bigint not null references problems(id) on delete cascade,
  source_code text not null check (length(source_code) <= 102400),
  status text not null default 'pending'
    check (status in ('pending','running','done','compile_error','error')),
  score numeric not null default 0,
  detail_json jsonb,
  created_at timestamptz not null default now(),
  started_at timestamptz
);
create index on submissions (status, created_at);
create index on submissions (user_id, problem_id, created_at desc);

-- worker: claim งาน 1 รายการ ปลอดภัยเมื่อมีหลาย worker; กู้งานที่ค้าง running เกิน 5 นาที
create function claim_submission() returns setof submissions
language sql as $$
  update submissions s set status = 'running', started_at = now()
  where s.id = (
    select id from submissions
    where status = 'pending' or (status = 'running' and started_at < now() - interval '5 minutes')
    order by created_at
    for update skip locked limit 1)
  returning s.*;
$$;
