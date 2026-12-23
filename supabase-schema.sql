-- Run this in the Supabase SQL editor for the Bible Planner project.
-- Supabase Auth owns credentials in auth.users; app data uses one row per user
-- in plans and one row per chapter in progress/notes.
create table if not exists public.plans (
  user_id uuid primary key references auth.users(id) on delete cascade,
  plan jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  chapter_id text not null,
  date date not null,
  done date,
  extra boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, chapter_id)
);

create table if not exists public.notes (
  user_id uuid not null references auth.users(id) on delete cascade,
  chapter_id text not null,
  text text not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, chapter_id)
);

alter table public.plans enable row level security;
alter table public.progress enable row level security;
alter table public.notes enable row level security;

create policy "users manage own plan" on public.plans for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users manage own progress" on public.progress for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users manage own notes" on public.notes for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select, insert, update, delete on public.plans to authenticated;
grant select, insert, update, delete on public.progress to authenticated;
grant select, insert, update, delete on public.notes to authenticated;
