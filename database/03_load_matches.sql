-- Load 2002/03 only. Validate staging before execution.
BEGIN;
INSERT INTO matches (
    season_id,
    home_team_id,
    away_team_id,
    home_goals,
    away_goals,
    match_date
)
SELECT
    season.season_id,
    ht.team_id,
    at.team_id,
    s.home_goals,
    s.away_goals,
    s.match_date
FROM match_staging s
CROSS JOIN (SELECT season_id FROM seasons WHERE season_name = '2002/03') season
JOIN teams ht
    ON ht.team_name = CASE s.home_team
        WHEN 'Man City' THEN 'Manchester City'
        WHEN 'Man United' THEN 'Manchester United'
        ELSE s.home_team
    END
JOIN teams at
    ON at.team_name = CASE s.away_team
        WHEN 'Man City' THEN 'Manchester City'
        WHEN 'Man United' THEN 'Manchester United'
        ELSE s.away_team
    END
WHERE NOT EXISTS (
    SELECT 1
    FROM matches m
    WHERE m.season_id = season.season_id
      AND m.match_date = s.match_date
      AND m.home_team_id = ht.team_id
      AND m.away_team_id = at.team_id
)
ON CONFLICT (season_id, match_date, home_team_id, away_team_id) DO NOTHING;

COMMIT;
