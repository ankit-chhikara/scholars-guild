-- ═══════════════════════════════════════════════════════════
--  THE SCHOLAR'S GUILD — Supabase Database Setup
--  Run this entire file in: Supabase → SQL Editor → New Query
-- ═══════════════════════════════════════════════════════════

-- 1. PLAYERS TABLE
create table if not exists players (
  id         uuid primary key default gen_random_uuid(),
  name       text not null,
  field      text not null,
  created_at timestamptz default now()
);

-- 2. SESSIONS TABLE
create table if not exists sessions (
  id         uuid primary key default gen_random_uuid(),
  player_id  uuid references players(id) on delete cascade,
  date       text not null,         -- YYYY-MM-DD
  minutes    int not null,
  type       text not null,
  quality    int not null default 2, -- 1, 2, or 3
  notes      text default '',
  xp         int not null default 0,
  created_at timestamptz default now()
);

-- 3. ENABLE ROW LEVEL SECURITY (open read/write for simplicity)
alter table players enable row level security;
alter table sessions enable row level security;

-- Allow anyone to read and write (suitable for a friend group game)
create policy "Public read players"  on players for select using (true);
create policy "Public insert players" on players for insert with check (true);

create policy "Public read sessions"  on sessions for select using (true);
create policy "Public insert sessions" on sessions for insert with check (true);

-- ═══════════════════════════════════════════════════════════
-- Done! Your database is ready.
-- Now add your Supabase URL and anon key into index.html
-- ═══════════════════════════════════════════════════════════
