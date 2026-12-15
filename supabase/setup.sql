-- The Rosewood Archives: shared booklet storage and administrator-only publishing
-- Run this once in Supabase Dashboard > SQL Editor > New query.

create table if not exists public.archive_books (
  id text primary key check (id in ('love', 'astoria', 'historius')),
  pages jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.archive_books enable row level security;

-- Everyone may read published books.
drop policy if exists "Anyone can read archive books" on public.archive_books;
create policy "Anyone can read archive books"
on public.archive_books for select
to anon, authenticated
using (true);

-- Only the designated administrator may create, update, or delete pages.
drop policy if exists "Archive admin can insert books" on public.archive_books;
create policy "Archive admin can insert books"
on public.archive_books for insert
to authenticated
with check (lower(coalesce(auth.jwt() ->> 'email', '')) = 'ancherinevdhooven@gmail.com');

drop policy if exists "Archive admin can update books" on public.archive_books;
create policy "Archive admin can update books"
on public.archive_books for update
to authenticated
using (lower(coalesce(auth.jwt() ->> 'email', '')) = 'ancherinevdhooven@gmail.com')
with check (lower(coalesce(auth.jwt() ->> 'email', '')) = 'ancherinevdhooven@gmail.com');

drop policy if exists "Archive admin can delete books" on public.archive_books;
create policy "Archive admin can delete books"
on public.archive_books for delete
to authenticated
using (lower(coalesce(auth.jwt() ->> 'email', '')) = 'ancherinevdhooven@gmail.com');

grant select on public.archive_books to anon, authenticated;
grant insert, update, delete on public.archive_books to authenticated;
