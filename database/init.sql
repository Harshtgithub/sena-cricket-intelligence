CREATE TABLE IF NOT EXISTS teams (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  country TEXT,
  team_type TEXT NOT NULL DEFAULT 'international'
);

CREATE TABLE IF NOT EXISTS players (
  id BIGSERIAL PRIMARY KEY,
  full_name TEXT NOT NULL,
  country TEXT,
  batting_style TEXT,
  bowling_style TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS venues (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  city TEXT,
  country TEXT,
  UNIQUE(name, city, country)
);

CREATE TABLE IF NOT EXISTS matches (
  id BIGSERIAL PRIMARY KEY,
  source TEXT NOT NULL,
  source_match_id TEXT NOT NULL,
  match_date DATE,
  format TEXT NOT NULL,
  competition TEXT,
  season TEXT,
  venue_id BIGINT REFERENCES venues(id),
  home_team_id BIGINT REFERENCES teams(id),
  away_team_id BIGINT REFERENCES teams(id),
  toss_winner_team_id BIGINT REFERENCES teams(id),
  toss_decision TEXT,
  result TEXT,
  UNIQUE(source, source_match_id)
);

CREATE TABLE IF NOT EXISTS innings (
  id BIGSERIAL PRIMARY KEY,
  match_id BIGINT NOT NULL REFERENCES matches(id) ON DELETE CASCADE,
  innings_number SMALLINT NOT NULL,
  batting_team_id BIGINT REFERENCES teams(id),
  bowling_team_id BIGINT REFERENCES teams(id),
  UNIQUE(match_id, innings_number)
);

CREATE TABLE IF NOT EXISTS deliveries (
  id BIGSERIAL PRIMARY KEY,
  innings_id BIGINT NOT NULL REFERENCES innings(id) ON DELETE CASCADE,
  over_number SMALLINT NOT NULL,
  ball_number SMALLINT NOT NULL,
  batter_id BIGINT REFERENCES players(id),
  bowler_id BIGINT REFERENCES players(id),
  non_striker_id BIGINT REFERENCES players(id),
  batter_runs SMALLINT NOT NULL DEFAULT 0,
  extras SMALLINT NOT NULL DEFAULT 0,
  total_runs SMALLINT NOT NULL DEFAULT 0,
  wicket_kind TEXT,
  player_out_id BIGINT REFERENCES players(id),
  source_delivery_key TEXT,
  UNIQUE(innings_id, source_delivery_key)
);

CREATE INDEX IF NOT EXISTS idx_matches_date ON matches(match_date);
CREATE INDEX IF NOT EXISTS idx_deliveries_batter ON deliveries(batter_id);
CREATE INDEX IF NOT EXISTS idx_deliveries_bowler ON deliveries(bowler_id);
