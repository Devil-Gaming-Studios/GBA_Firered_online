create table if not exists public.saves (
  player_id text primary key,
  save_b64 text,
  state_b64 text,
  updated_at timestamptz not null default now()
);
alter table public.saves add column if not exists state_b64 text;
alter table public.saves alter column save_b64 drop not null;

alter table public.saves enable row level security;
drop policy if exists "open read" on public.saves;
drop policy if exists "open insert" on public.saves;
drop policy if exists "open update" on public.saves;
create policy "open read"   on public.saves for select using (true);
create policy "open insert" on public.saves for insert with check (true);
create policy "open update" on public.saves for update using (true) with check (true);

grant usage on schema public to anon;
grant select, insert, update on public.saves to anon;
