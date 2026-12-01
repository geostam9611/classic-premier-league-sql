-- PostgreSQL schema. Run in a new, empty database.
BEGIN;
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE seasons (
    season_id SERIAL PRIMARY KEY,
    season_name VARCHAR(20) NOT NULL UNIQUE
);
CREATE TABLE matches (
    match_id SERIAL PRIMARY KEY,
    season_id INTEGER NOT NULL REFERENCES seasons(season_id),
    home_team_id INTEGER NOT NULL REFERENCES teams(team_id),
    away_team_id INTEGER NOT NULL REFERENCES teams(team_id),
    home_goals INTEGER NOT NULL CHECK (home_goals >= 0),
    away_goals INTEGER NOT NULL CHECK (away_goals >= 0),
    match_date DATE NOT NULL,
    CHECK (home_team_id <> away_team_id),
    UNIQUE (season_id, match_date, home_team_id, away_team_id)
);
CREATE TABLE match_staging (
    match_date DATE,
    home_team VARCHAR(50),
    away_team VARCHAR(50),
    home_goals INTEGER,
    away_goals INTEGER
);
COMMIT;
