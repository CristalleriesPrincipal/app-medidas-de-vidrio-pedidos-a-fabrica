-- Configuración de la base de datos para "Medidas de vidrio".
-- Pégalo entero en Supabase → SQL Editor → New query, y pulsa Run.
-- Solo los usuarios con sesión iniciada (la cuenta de la empresa) pueden leer o escribir.

-- Pedidos: un registro por pedido, con sus medidas dentro de "data".
create table if not exists public.pedidos (
  id          text primary key,
  data        jsonb not null,
  operario    text,
  cliente     text,
  fecha       date,
  enviado     boolean not null default false,
  borrado     boolean not null default false,
  updated_at  timestamptz not null default now()
);
create index if not exists pedidos_updated_idx on public.pedidos (updated_at desc);

-- Ajustes compartidos: descuentos por perfil y tipos de vidrio.
create table if not exists public.ajustes (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

-- La hora de cada cambio la pone el servidor (la app la usa para sincronizar).
create or replace function public.poner_updated_at() returns trigger
language plpgsql as $$ begin new.updated_at = now(); return new; end $$;
drop trigger if exists pedidos_updated_at on public.pedidos;
create trigger pedidos_updated_at before insert or update on public.pedidos
  for each row execute function public.poner_updated_at();
drop trigger if exists ajustes_updated_at on public.ajustes;
create trigger ajustes_updated_at before insert or update on public.ajustes
  for each row execute function public.poner_updated_at();

-- Permisos de tabla para la cuenta de la empresa (los proyectos nuevos no los dan por defecto).
grant usage on schema public to authenticated;
grant select, insert, update on public.pedidos to authenticated;
grant select, insert, update on public.ajustes to authenticated;

alter table public.pedidos enable row level security;
alter table public.ajustes enable row level security;

-- Nadie borra filas de verdad: un pedido borrado se marca con "borrado".
drop policy if exists "equipo lee pedidos" on public.pedidos;
drop policy if exists "equipo crea pedidos" on public.pedidos;
drop policy if exists "equipo cambia pedidos" on public.pedidos;
create policy "equipo lee pedidos"    on public.pedidos for select to authenticated using (true);
create policy "equipo crea pedidos"   on public.pedidos for insert to authenticated with check (true);
create policy "equipo cambia pedidos" on public.pedidos for update to authenticated using (true) with check (true);

drop policy if exists "equipo lee ajustes" on public.ajustes;
drop policy if exists "equipo crea ajustes" on public.ajustes;
drop policy if exists "equipo cambia ajustes" on public.ajustes;
create policy "equipo lee ajustes"    on public.ajustes for select to authenticated using (true);
create policy "equipo crea ajustes"   on public.ajustes for insert to authenticated with check (true);
create policy "equipo cambia ajustes" on public.ajustes for update to authenticated using (true) with check (true);

-- Fotos de los huecos: carpeta privada "fotos".
insert into storage.buckets (id, name, public)
values ('fotos', 'fotos', false)
on conflict (id) do nothing;

drop policy if exists "equipo ve fotos" on storage.objects;
drop policy if exists "equipo sube fotos" on storage.objects;
create policy "equipo ve fotos"   on storage.objects for select to authenticated using (bucket_id = 'fotos');
create policy "equipo sube fotos" on storage.objects for insert to authenticated with check (bucket_id = 'fotos');

-- Avisos al instante en el despacho cuando un operario guarda algo.
do $$ begin
  alter publication supabase_realtime add table public.pedidos;
exception when duplicate_object then null; end $$;
