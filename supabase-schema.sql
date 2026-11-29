-- Inner Weather: one private row per user per day.
-- Run this in Supabase Dashboard -> SQL Editor.

create table if not exists public.mood_entries (
  user_id uuid not null references auth.users (id) on delete cascade,
  entry_date date not null,
  entry jsonb not null check (jsonb_typeof(entry) = 'object'),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, entry_date)
);

alter table public.mood_entries enable row level security;
revoke all on table public.mood_entries from anon, authenticated;
grant select, insert, update, delete on table public.mood_entries to authenticated;
grant usage on schema public to authenticated;

drop policy if exists "Read own journal entries" on public.mood_entries;
drop policy if exists "Create own journal entries" on public.mood_entries;
drop policy if exists "Update own journal entries" on public.mood_entries;
drop policy if exists "Delete own journal entries" on public.mood_entries;

create policy "Read own journal entries"
  on public.mood_entries for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Create own journal entries"
  on public.mood_entries for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Update own journal entries"
  on public.mood_entries for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Delete own journal entries"
  on public.mood_entries for delete to authenticated
  using ((select auth.uid()) = user_id);
