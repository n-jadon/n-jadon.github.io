-- Run this script once in your Supabase Dashboard -> SQL Editor.
-- It creates the per-user dashboard_state table, enables Row Level Security (RLS),
-- and configures explicit Data API grants for authenticated users only.

create table if not exists public.dashboard_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint dashboard_state_data_is_object check (jsonb_typeof(data) = 'object')
);

-- Keep updated_at current on every update.
create or replace function public.set_dashboard_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists trg_dashboard_state_updated_at on public.dashboard_state;
create trigger trg_dashboard_state_updated_at
  before update on public.dashboard_state
  for each row
  execute function public.set_dashboard_updated_at();

-- Enforce database-level tenant isolation.
alter table public.dashboard_state enable row level security;

-- Explicit grants: revoke anon access and grant only what authenticated users need.
revoke all on table public.dashboard_state from anon, authenticated;
grant select, insert, update, delete on table public.dashboard_state to authenticated;

drop policy if exists "dashboard_state_select_own" on public.dashboard_state;
create policy "dashboard_state_select_own"
  on public.dashboard_state
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "dashboard_state_insert_own" on public.dashboard_state;
create policy "dashboard_state_insert_own"
  on public.dashboard_state
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "dashboard_state_update_own" on public.dashboard_state;
create policy "dashboard_state_update_own"
  on public.dashboard_state
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "dashboard_state_delete_own" on public.dashboard_state;
create policy "dashboard_state_delete_own"
  on public.dashboard_state
  for delete
  to authenticated
  using ((select auth.uid()) = user_id);
