-- Run this in Supabase SQL Editor. It stores an entitlement row per user.
create table if not exists public.premium_entitlements (
  user_id uuid primary key references auth.users(id) on delete cascade,
  premium_until timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.premium_entitlements enable row level security;
drop policy if exists "Users read own entitlement" on public.premium_entitlements;
create policy "Users read own entitlement" on public.premium_entitlements
  for select to authenticated using (auth.uid() = user_id);
-- No client insert/update policies are intentionally created. A trusted server/webhook
-- must validate a payment before updating premium_until using server-only credentials.
