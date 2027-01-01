-- Запусти этот SQL в Supabase SQL Editor после создания проекта.
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  external_id text,
  customer text not null,
  product text not null,
  currency text not null check (currency in ('TRY','RUB')),
  amount numeric(12,2) not null default 0,
  cost numeric(12,2) not null default 0,
  status text not null default 'Новый',
  created_at timestamptz not null default now()
);
create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  kind text not null check (kind in ('income','expense')),
  currency text not null check (currency in ('TRY','RUB')),
  amount numeric(12,2) not null,
  created_at timestamptz not null default now()
);
alter table public.orders enable row level security;
alter table public.transactions enable row level security;
create policy "Users manage own orders" on public.orders for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own transactions" on public.transactions for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
