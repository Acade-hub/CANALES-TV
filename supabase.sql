-- SUPER SUPER TV: ejecutar en Supabase > SQL Editor > New query > RUN
-- Agrega la fecha de vencimiento de 30 días sin borrar usuarios existentes.
create table if not exists public.tv_users (
 id bigint generated always as identity primary key,
 username text unique not null,
 email text unique not null,
 password text not null,
 voucher text,
 approved boolean default false,
 created_at timestamptz default now()
);
alter table public.tv_users add column if not exists approved_at timestamptz;
alter table public.tv_users add column if not exists expires_at timestamptz;
update public.tv_users set expires_at=coalesce(approved_at,created_at,now())+interval '30 days' where approved=true and expires_at is null;

-- ADVERTENCIA: el proyecto original usa contraseñas en texto y políticas RLS abiertas.
-- El plazo de 30 días funciona en esta versión, pero NO es antifraude ni seguro ante
-- manipulación directa de la API. Antes de cobrar a usuarios reales, migrar a Supabase
-- Auth + Edge Functions y políticas RLS privadas para ocultar contraseñas y vouchers.
