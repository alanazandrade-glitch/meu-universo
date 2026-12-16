-- Meu Universo v3.0 — esquema Supabase
-- Execute no SQL Editor do projeto Supabase.
create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

drop policy if exists "Users can read own Meu Universo data" on public.user_data;
create policy "Users can read own Meu Universo data"
  on public.user_data for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own Meu Universo data" on public.user_data;
create policy "Users can insert own Meu Universo data"
  on public.user_data for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own Meu Universo data" on public.user_data;
create policy "Users can update own Meu Universo data"
  on public.user_data for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Nunca exponha service_role no navegador. Use somente chave publicável/anon.
