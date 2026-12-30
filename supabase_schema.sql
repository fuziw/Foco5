-- ============================================================================
-- Foco5 — Schema de Sincronização na Nuvem (Supabase Postgres + RLS)
-- Cole e execute este script no SQL Editor do seu projeto Supabase.
-- ============================================================================

create table if not exists public.foco5_states (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Ativa Row Level Security (RLS) para garantir que cada usuário
-- só consiga ler, inserir e atualizar os próprios dados.
alter table public.foco5_states enable row level security;

drop policy if exists "Foco5: select own state" on public.foco5_states;
create policy "Foco5: select own state"
  on public.foco5_states
  for select
  using (auth.uid() = user_id);

drop policy if exists "Foco5: insert own state" on public.foco5_states;
create policy "Foco5: insert own state"
  on public.foco5_states
  for insert
  with check (auth.uid() = user_id);

drop policy if exists "Foco5: update own state" on public.foco5_states;
create policy "Foco5: update own state"
  on public.foco5_states
  for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Foco5: delete own state" on public.foco5_states;
create policy "Foco5: delete own state"
  on public.foco5_states
  for delete
  using (auth.uid() = user_id);
