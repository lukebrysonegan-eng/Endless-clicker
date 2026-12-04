-- Deep Bore online accounts, saves and leaderboard.
-- Run this once in your Supabase project: SQL Editor -> New query -> paste -> Run.

-- Usernames. Each account has one, chosen when the account is made.
create table if not exists public.profiles (
  id uuid primary key references auth.users on delete cascade,
  username text not null check (username ~ '^[A-Za-z0-9_]{3,16}$'),
  created_at timestamptz not null default now()
);
create unique index if not exists profiles_username_lower on public.profiles (lower(username));
alter table public.profiles enable row level security;
drop policy if exists "Anyone can see usernames" on public.profiles;
create policy "Anyone can see usernames" on public.profiles for select using (true);
drop policy if exists "Players create their own profile" on public.profiles;
create policy "Players create their own profile" on public.profiles for insert with check (auth.uid() = id);

-- Saved games. Only the player can read or change their own save.
create table if not exists public.saves (
  user_id uuid primary key references auth.users on delete cascade,
  data text not null check (length(data) < 200000),
  updated_at timestamptz not null default now()
);
alter table public.saves enable row level security;
drop policy if exists "Players read their own save" on public.saves;
create policy "Players read their own save" on public.saves for select using (auth.uid() = user_id);
drop policy if exists "Players create their own save" on public.saves;
create policy "Players create their own save" on public.saves for insert with check (auth.uid() = user_id);
drop policy if exists "Players update their own save" on public.saves;
create policy "Players update their own save" on public.saves for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Scores. Everyone can read them; each player can only write their own.
-- score is log10 of the player's lifetime ore (the game stores huge numbers that way).
create table if not exists public.scores (
  user_id uuid primary key references auth.users on delete cascade,
  score double precision not null,
  depth double precision not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.scores enable row level security;
drop policy if exists "Anyone can see scores" on public.scores;
create policy "Anyone can see scores" on public.scores for select using (true);
drop policy if exists "Players create their own score" on public.scores;
create policy "Players create their own score" on public.scores for insert with check (auth.uid() = user_id);
drop policy if exists "Players update their own score" on public.scores;
create policy "Players update their own score" on public.scores for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- The leaderboard the game reads: scores with usernames attached.
create or replace view public.leaderboard with (security_invoker = true) as
  select s.user_id, p.username, s.score, s.depth
  from public.scores s join public.profiles p on p.id = s.user_id;
grant select on public.leaderboard to anon, authenticated;
