-- Regalus: configuración de selecciones reversibles
-- Ejecuta este archivo en Supabase > SQL Editor > New query > Run.
-- Conserva las selecciones existentes que sigan teniendo un identificador válido.

create table if not exists public.gift_reservations (
  gift_id text primary key,
  created_at timestamptz not null default now()
);

alter table public.gift_reservations enable row level security;

-- Actualiza la lista permitida para incluir la experiencia y los siete trocitos del horno.
alter table public.gift_reservations
  drop constraint if exists gift_reservations_gift_id_check;

alter table public.gift_reservations
  add constraint gift_reservations_gift_id_check
  check (gift_id in (
    'ducha-bucal-panasonic',
    'trio-mini-ollas-los-lovers',
    'bolso-soft-ona-cobalt-blue',
    'funda-portatil-olend-cobalt-blue',
    'experiencia-masaje-hidratacion',
    'horno-puerta',
    'horno-pirolisis',
    'horno-bandeja',
    'horno-ventilador',
    'horno-mandos',
    'horno-luz',
    'horno-instalacion'
  ));

drop policy if exists "Public can read reservation status" on public.gift_reservations;
create policy "Public can read reservation status"
  on public.gift_reservations for select to anon, authenticated
  using (true);

drop policy if exists "Public can create a reservation" on public.gift_reservations;
create policy "Public can create a reservation"
  on public.gift_reservations for insert to anon, authenticated
  with check (gift_id in (
    'ducha-bucal-panasonic',
    'trio-mini-ollas-los-lovers',
    'bolso-soft-ona-cobalt-blue',
    'funda-portatil-olend-cobalt-blue',
    'experiencia-masaje-hidratacion',
    'horno-puerta',
    'horno-pirolisis',
    'horno-bandeja',
    'horno-ventilador',
    'horno-mandos',
    'horno-luz',
    'horno-instalacion'
  ));

-- Permite desmarcar una selección para que vuelva a estar disponible.
-- Importante: al no haber cuentas, cualquier visitante puede desmarcar cualquier elección.
drop policy if exists "Public can release a reservation" on public.gift_reservations;
create policy "Public can release a reservation"
  on public.gift_reservations for delete to anon, authenticated
  using (true);

grant select, insert, delete on public.gift_reservations to anon, authenticated;
