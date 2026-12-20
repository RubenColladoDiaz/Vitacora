-- SCRUM-13: modelo de datos de Finanzas

-- ---------- Tablas ----------

create table public.categorias (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  nombre text not null check (btrim(nombre) <> ''),
  color text,
  archivada boolean not null default false,
  creado_en timestamptz not null default now(),
  -- Permite que otras tablas exijan que la categoría sea de la misma persona
  unique (id, user_id)
);

create table public.suscripciones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  categoria_id uuid not null,
  nombre text not null check (btrim(nombre) <> ''),
  importe numeric(12, 2) not null check (importe > 0),
  frecuencia text not null check (frecuencia in ('semanal', 'mensual', 'anual')),
  -- Conserva el día original: si es 31, febrero no lo cambia para siempre a 28
  primer_cargo date not null,
  proximo_cargo date not null,
  activa boolean not null default true,
  creado_en timestamptz not null default now(),
  unique (id, user_id),
  check (proximo_cargo >= primer_cargo),
  foreign key (categoria_id, user_id) references public.categorias (id, user_id)
);

create table public.movimientos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  categoria_id uuid not null,
  -- Solo se rellena si el movimiento viene de una suscripción
  suscripcion_id uuid,
  tipo text not null check (tipo in ('gasto', 'ingreso')),
  importe numeric(12, 2) not null check (importe > 0),
  fecha date not null,
  nota text,
  creado_en timestamptz not null default now(),
  -- Una suscripción no se anota dos veces en la misma fecha
  unique (suscripcion_id, fecha),
  -- Una categoría en uso no se puede borrar, solo archivar
  foreign key (categoria_id, user_id) references public.categorias (id, user_id),
  foreign key (suscripcion_id, user_id) references public.suscripciones (id, user_id)
    on delete set null (suscripcion_id)
);

create table public.presupuestos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  categoria_id uuid not null,
  limite_mensual numeric(12, 2) not null check (limite_mensual > 0),
  creado_en timestamptz not null default now(),
  -- Un solo presupuesto por categoría
  unique (categoria_id, user_id),
  foreign key (categoria_id, user_id) references public.categorias (id, user_id)
    on delete cascade
);

create table public.metas_ahorro (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  nombre text not null check (btrim(nombre) <> ''),
  objetivo numeric(12, 2) not null check (objetivo > 0),
  fecha_limite date not null,
  creado_en timestamptz not null default now(),
  unique (id, user_id)
);

-- Lo ahorrado en una meta es la suma de sus aportaciones
create table public.aportaciones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  meta_id uuid not null,
  importe numeric(12, 2) not null check (importe > 0),
  fecha date not null,
  creado_en timestamptz not null default now(),
  foreign key (meta_id, user_id) references public.metas_ahorro (id, user_id)
    on delete cascade
);

-- ---------- Índices ----------

create index on public.categorias (user_id);
create index on public.suscripciones (user_id, proximo_cargo);
create index on public.suscripciones (categoria_id);
create index on public.movimientos (user_id, fecha desc);
create index on public.movimientos (categoria_id);
create index on public.presupuestos (user_id);
create index on public.metas_ahorro (user_id);
create index on public.aportaciones (user_id);
create index on public.aportaciones (meta_id);

-- ---------- Seguridad: cada persona solo accede a sus filas ----------

alter table public.categorias enable row level security;
alter table public.suscripciones enable row level security;
alter table public.movimientos enable row level security;
alter table public.presupuestos enable row level security;
alter table public.metas_ahorro enable row level security;
alter table public.aportaciones enable row level security;

grant select, insert, update, delete on
  public.categorias,
  public.suscripciones,
  public.movimientos,
  public.presupuestos,
  public.metas_ahorro,
  public.aportaciones
to authenticated;

create policy "Solo mis filas" on public.categorias for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Solo mis filas" on public.suscripciones for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Solo mis filas" on public.movimientos for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Solo mis filas" on public.presupuestos for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Solo mis filas" on public.metas_ahorro for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Solo mis filas" on public.aportaciones for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
