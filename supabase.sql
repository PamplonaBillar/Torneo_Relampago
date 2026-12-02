-- Torneo Relámpago Navideño · Massé Club de Billar
-- Se puede ejecutar varias veces sin error en Supabase → SQL Editor → New query → Run

create table if not exists public.relampago_docs (
  path        text primary key,          -- 'meta/indice' o 'torneos/<id>'
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

alter table public.relampago_docs enable row level security;

-- Cualquiera (participantes, sin iniciar sesión) puede LEER
drop policy if exists "leer_todos" on public.relampago_docs;
create policy "leer_todos" on public.relampago_docs
  for select using (true);

-- Solo usuarios con sesión iniciada (el administrador) pueden ESCRIBIR
drop policy if exists "admin_inserta" on public.relampago_docs;
create policy "admin_inserta" on public.relampago_docs
  for insert to authenticated with check (true);

drop policy if exists "admin_actualiza" on public.relampago_docs;
create policy "admin_actualiza" on public.relampago_docs
  for update to authenticated using (true) with check (true);

drop policy if exists "admin_borra" on public.relampago_docs;
create policy "admin_borra" on public.relampago_docs
  for delete to authenticated using (true);

-- Resultados en vivo (Realtime)
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'relampago_docs'
  ) then
    alter publication supabase_realtime add table public.relampago_docs;
  end if;
end $$;
