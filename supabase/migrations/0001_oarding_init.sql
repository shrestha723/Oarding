-- Oarding schema: only signed-in users whose email is on the hr_users allow-list can read/write.
create table public.hr_users (
  email text primary key
);

create table public.joiners (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table public.leavers (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table public.settings (
  id int primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create or replace function public.is_hr()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.hr_users
    where lower(email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;
revoke all on function public.is_hr() from public, anon;
grant execute on function public.is_hr() to authenticated;

alter table public.hr_users enable row level security;
alter table public.joiners   enable row level security;
alter table public.leavers   enable row level security;
alter table public.settings  enable row level security;

create policy "own allow-list row" on public.hr_users
  for select to authenticated
  using (lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));

create policy "hr full access" on public.joiners
  for all to authenticated using (public.is_hr()) with check (public.is_hr());
create policy "hr full access" on public.leavers
  for all to authenticated using (public.is_hr()) with check (public.is_hr());
create policy "hr full access" on public.settings
  for all to authenticated using (public.is_hr()) with check (public.is_hr());

revoke all on public.hr_users, public.joiners, public.leavers, public.settings from anon;
