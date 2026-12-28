-- ตารางของระบบบัญชีผู้ใช้ (เซิร์ฟเวอร์รันไฟล์นี้เองครั้งแรกถ้ายังไม่มีตาราง)
create schema if not exists cgrader;
create table if not exists cgrader.users (
  id bigserial primary key,
  username text not null unique check (username ~ '^[a-z0-9_.-]{3,20}$'),
  display_name text not null, pw_salt text not null, pw_hash text not null,
  created_at timestamptz not null default now());
create table if not exists cgrader.sessions (
  token_hash text primary key,
  user_id bigint not null references cgrader.users(id) on delete cascade,
  created_at timestamptz not null default now());
create table if not exists cgrader.submissions (
  id bigserial primary key,
  user_id bigint not null references cgrader.users(id) on delete cascade,
  problem_id text not null, verdict text not null, passed int not null, total int not null, code text not null,
  created_at timestamptz not null default now());
create index if not exists submissions_user_time on cgrader.submissions (user_id, created_at desc);
create index if not exists submissions_problem on cgrader.submissions (problem_id, verdict);
create table if not exists cgrader.user_state (
  user_id bigint primary key references cgrader.users(id) on delete cascade,
  progress jsonb not null default '{}'::jsonb, game jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now());
-- กันการอ่านผ่าน Supabase API: เปิด RLS โดยไม่มี policy (เซิร์ฟเวอร์ต่อตรงด้วยเจ้าของตาราง)
alter table cgrader.users enable row level security;
alter table cgrader.sessions enable row level security;
alter table cgrader.submissions enable row level security;
alter table cgrader.user_state enable row level security;
