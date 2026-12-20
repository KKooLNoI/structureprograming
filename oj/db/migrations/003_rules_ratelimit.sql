-- สำหรับฐานข้อมูลที่สร้างไว้แล้ว (schema.sql รันเฉพาะตอนสร้าง volume ครั้งแรก):
--   docker compose exec -T db psql -U oj oj < db/migrations/003_rules_ratelimit.sql
alter table problems add column if not exists require_fns text[] not null default '{}';
alter table problems add column if not exists forbid_kw text[] not null default '{}';
alter table problems drop constraint if exists problems_compare_mode_check;
alter table problems add constraint problems_compare_mode_check
  check (compare_mode in ('exact','unordered','tokens','float'));

create table if not exists login_failures (
  id bigint generated always as identity primary key,
  kind text not null,
  email text,
  ip text,
  at timestamptz not null default now()
);
create index if not exists login_failures_email_idx on login_failures (kind, email, at);
create index if not exists login_failures_ip_idx on login_failures (kind, ip, at);
