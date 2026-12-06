create table if not exists public.saves (
  player_id text primary key,
  save_b64 text not null,
  updated_at timestamptz not null default now()
);

alter table public.saves enable row level security;

-- hobby project: anyone with the anon key can read/write any row
create policy "open read"   on public.saves for select using (true);
create policy "open insert" on public.saves for insert with check (true);
create policy "open update" on public.saves for update using (true) with check (true);
