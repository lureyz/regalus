-- Regalus: inicialización de reservas
-- Ejecuta este archivo una sola vez (o vuelve a ejecutarlo: es idempotente)
-- en Supabase > SQL Editor > New query > Run.

create table if not exists public.gift_reservations (
  gift_id text primary key
    check (gift_id in (
      'ducha-bucal-panasonic',
      'trio-mini-ollas-los-lovers',
      'bolso-soft-ona-cobalt-blue'
    )),
  created_at timestamptz not null default now()
);

alter table public.gift_reservations enable row level security;

-- La web solo puede consultar qué identificadores ya están reservados.
drop policy if exists "Public can read reservation status" on public.gift_reservations;
create policy "Public can read reservation status"
  on public.gift_reservations
  for select
  to anon, authenticated
  using (true);

-- Cualquier visitante puede reservar uno de los tres regalos permitidos.
-- La clave primaria impide que dos personas reserven el mismo regalo.
drop policy if exists "Public can create a reservation" on public.gift_reservations;
create policy "Public can create a reservation"
  on public.gift_reservations
  for insert
  to anon, authenticated
  with check (
    gift_id in (
      'ducha-bucal-panasonic',
      'trio-mini-ollas-los-lovers',
      'bolso-soft-ona-cobalt-blue'
    )
  );

grant select, insert on public.gift_reservations to anon, authenticated;

-- No se crean políticas de UPDATE ni DELETE:
-- las reservas no se pueden editar ni cancelar desde la web.
