-- Myší dárkovník: tabulka gifts (Supabase → SQL Editor → New query → Run)
-- Tabulka je otevřená (bez přihlášení), proto do ní nepatří nic citlivého.

create table if not exists public.gifts (
  id text primary key,
  title text not null default '',
  occasion text not null default '',
  recipient text not null default '',
  price numeric,
  date text not null default '',
  person text not null default '',
  link text not null default '',
  important boolean not null default false,
  secret boolean not null default false,
  owner text not null default '',
  done boolean not null default false,
  created bigint not null default 0
);

alter table public.gifts enable row level security;
create policy "public read gifts"   on public.gifts for select using (true);
create policy "public insert gifts" on public.gifts for insert with check (true);
create policy "public update gifts" on public.gifts for update using (true) with check (true);
create policy "public delete gifts" on public.gifts for delete using (true);

alter publication supabase_realtime add table public.gifts;
