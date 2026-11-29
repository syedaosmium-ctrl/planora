-- Planora: run once in Supabase -> SQL Editor.
-- Stores each signed-in user's planner data. Row Level Security means
-- every user can only read and change their own row.

create table if not exists public.planora_state (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null default '{}',
  updated_at timestamptz not null default now()
);

alter table public.planora_state enable row level security;

create policy "own state" on public.planora_state
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));
