-- Matches Validation
-- Read-only queries; run after loading match data.

select *
from matches m
where home_goals is null
or away_goals is null;

select count(*) as missing_scores_matches
from matches m
where home_goals is null
or away_goals is null;

select
count(*) as total_matches,
count(match_date) as matches_with_date
from matches m;

select
s.season_name,
count(m.match_id) as total_matches
from seasons s
join matches m
on s.season_id=m.season_id
where s.season_id=1
group by s.season_name;

SELECT
    COUNT(*) AS total_matches,

    COUNT(*) FILTER (
        WHERE match_date IS NULL
    ) AS missing_dates,

    COUNT(*) FILTER (
        WHERE home_team_id IS NULL
           OR away_team_id IS NULL
    ) AS missing_teams,

    COUNT(*) FILTER (
        WHERE home_goals IS NULL
           OR away_goals IS NULL
    ) AS missing_scores,

    COUNT(*) FILTER (
        WHERE home_goals < 0
           OR away_goals < 0
    ) AS invalid_scores,

    COUNT(*) FILTER (
        WHERE home_team_id = away_team_id
    ) AS same_team_matches

FROM matches;

SELECT
    COUNT(*) AS total_matches,
    COUNT(DISTINCT season_id) AS seasons,
    COUNT(DISTINCT home_team_id) AS home_teams,
    COUNT(DISTINCT away_team_id) AS away_teams
FROM matches;
