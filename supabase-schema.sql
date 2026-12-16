-- Meu Universo v3.0 — Supabase
-- Segurança: cada conta autenticada só acessa seu próprio registro.
create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;
revoke all on table public.user_data from anon;
grant select, insert, update, delete on table public.user_data to authenticated;
grant usage on schema public to authenticated;

drop policy if exists "Users can read own Meu Universo data" on public.user_data;
create policy "Users can read own Meu Universo data"
  on public.user_data for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert own Meu Universo data" on public.user_data;
create policy "Users can insert own Meu Universo data"
  on public.user_data for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update own Meu Universo data" on public.user_data;
create policy "Users can update own Meu Universo data"
  on public.user_data for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete own Meu Universo data" on public.user_data;
create policy "Users can delete own Meu Universo data"
  on public.user_data for delete to authenticated
  using ((select auth.uid()) = user_id);

create or replace function public.set_meu_universo_updated_at()
returns trigger
language plpgsql
set search_path = pg_catalog
as $$
begin
  new.updated_at = pg_catalog.now();
  return new;
end;
$$;

drop trigger if exists set_meu_universo_updated_at on public.user_data;
create trigger set_meu_universo_updated_at
before update on public.user_data
for each row execute function public.set_meu_universo_updated_at();

do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime')
     and not exists (
       select 1 from pg_publication_tables
       where pubname = 'supabase_realtime'
         and schemaname = 'public'
         and tablename = 'user_data'
     ) then
    alter publication supabase_realtime add table public.user_data;
  end if;
end $$;
