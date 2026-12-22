-- =========================================================================
-- SQL para PanchyBiblio (Nuestra Biblioteca Compartida) en Supabase
-- Copia y pega todo este archivo en: Supabase -> SQL Editor -> New query -> Run
-- =========================================================================

-- 1. Tabla de libros
create table if not exists public.books (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null,
  author text default '',
  saga text default '',
  publisher text default '',
  pub_date text default '',
  cover_url text default '',
  synopsis text default '',
  buy_url text default '',
  price numeric default 0,
  pages integer default 0,
  added_by text default 'p1',
  status text default 'pendiente' check (status in ('pendiente', 'comprado', 'leido')),
  priority integer default 0,
  rating integer default 0 check (rating >= 0 and rating <= 5),
  review text default '',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- 2. Tabla de configuración (nombres de las personas)
create table if not exists public.library_config (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  p1_name text not null default 'Paulichurri',
  p2_name text not null default 'Danichurri',
  updated_at timestamptz default now()
);

-- 3. Activar Row Level Security (RLS) para que los datos sean privados
alter table public.books enable row level security;
alter table public.library_config enable row level security;

-- 4. Políticas de seguridad para public.books
drop policy if exists "books_select_own" on public.books;
create policy "books_select_own"
  on public.books for select
  using (auth.uid() = user_id);

drop policy if exists "books_insert_own" on public.books;
create policy "books_insert_own"
  on public.books for insert
  with check (auth.uid() = user_id);

drop policy if exists "books_update_own" on public.books;
create policy "books_update_own"
  on public.books for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "books_delete_own" on public.books;
create policy "books_delete_own"
  on public.books for delete
  using (auth.uid() = user_id);

-- 5. Políticas de seguridad para public.library_config
drop policy if exists "config_select_own" on public.library_config;
create policy "config_select_own"
  on public.library_config for select
  using (auth.uid() = user_id);

drop policy if exists "config_insert_own" on public.library_config;
create policy "config_insert_own"
  on public.library_config for insert
  with check (auth.uid() = user_id);

drop policy if exists "config_update_own" on public.library_config;
create policy "config_update_own"
  on public.library_config for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- 6. Índices útiles
create index if not exists idx_books_user_priority on public.books (user_id, priority);
