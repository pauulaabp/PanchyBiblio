-- PanchyBiblio: columnas nuevas para progreso y reseñas por persona.
-- Ejecuta esto UNA VEZ en Supabase (SQL Editor) ANTES de subir el nuevo index.html.
-- No borra ni modifica ningún libro existente: solo añade columnas con valores por defecto.

alter table public.books add column if not exists rating_p1 integer not null default 0;
alter table public.books add column if not exists rating_p2 integer not null default 0;
alter table public.books add column if not exists review_p1 text not null default '';
alter table public.books add column if not exists review_p2 text not null default '';
alter table public.books add column if not exists current_page_p1 integer not null default 0;
alter table public.books add column if not exists current_page_p2 integer not null default 0;
alter table public.books add column if not exists reading_p1 boolean not null default false;
alter table public.books add column if not exists reading_p2 boolean not null default false;
alter table public.books add column if not exists finished_p1 boolean not null default false;
alter table public.books add column if not exists finished_p2 boolean not null default false;

-- Opcional: pasar la reseña antigua (única) a la persona que propuso el libro,
-- para que no se pierda al estrenar las reseñas comparativas.
update public.books
set rating_p1 = coalesce(rating, 0), review_p1 = coalesce(review, '')
where added_by = 'p1' and rating_p1 = 0 and review_p1 = '';

update public.books
set rating_p2 = coalesce(rating, 0), review_p2 = coalesce(review, '')
where added_by = 'p2' and rating_p2 = 0 and review_p2 = '';
