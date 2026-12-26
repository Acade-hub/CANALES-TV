-- Ejecutar en Supabase > SQL Editor
create table if not exists public.usuarios_tv(
 id bigint generated always as identity primary key,
 nombre text, usuario text unique not null, correo text, password text not null,
 estado text default 'pendiente', monto numeric default 1, cuenta text default '0019861282',
 created_at timestamptz default now());
alter table public.usuarios_tv enable row level security;
create policy "lectura" on public.usuarios_tv for select using(true);
create policy "registro" on public.usuarios_tv for insert with check(true);
create policy "actualizar" on public.usuarios_tv for update using(true) with check(true);
