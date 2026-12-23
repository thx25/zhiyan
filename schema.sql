-- 「智研」云同步所需的 Supabase 数据库表
-- 用法：在 Supabase 控制台 → SQL Editor 里粘贴并执行一次即可

create table if not exists user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table user_data enable row level security;

create policy "users can access own data" on user_data
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
