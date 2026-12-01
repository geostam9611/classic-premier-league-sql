-- Aggregations
-- Read-only queries; run after loading match data.

select count(*) as total_matches
from matches;

select sum(home_goals + away_goals) as total_goals
from matches;

select
season_id,
count(*) as matches_played
from matches
group by season_id
order by season_id;

select season_id,
sum(home_goals+away_goals) as total_goals
from matches
group by season_id
order by season_id;

select
s.season_name,
count(*) as matches_played,
sum(m.home_goals+m.away_goals) as total_goals
from matches m
join seasons s
on m.season_id=s.season_id
group by s.season_name
order by s.season_name asc;

select
s.season_name,
count(m.match_id) as matches_played
from seasons s
join matches m
on m.season_id=s.season_id
group by s.season_id
order by s.season_name;

select
s.season_name,
sum(m.home_goals + m.away_goals) as total_goals
from matches m
join seasons s
on m.season_id=s.season_id
group by s.season_name
order by s.season_name;

select
s.season_name,
avg(m.home_goals + m.away_goals) as avg_goals_per_match
from matches m
join seasons s
on m.season_id=s.season_id
group by s.season_name
order by s.season_name;

select
s.season_name,
sum(case
	when m.home_goals>m.away_goals then 1
	else 0
end
) as home_wins,
sum(case
	when m.home_goals<m.away_goals then 1
	else 0
end
) as away_wins,
sum(case
	when m.home_goals=m.away_goals then 1
	else 0
end
) as draws
from matches m
join seasons s
on m.season_id=s.season_id
group by s.season_name
order by s.season_name;

select
s.season_name,
count(m.match_id) as matches_played,
sum(m.home_goals + m.away_goals) as total_goals,
round(avg(m.home_goals + m.away_goals), 2) as avg_goals_per_match,
sum(case
	when m.home_goals>m.away_goals then 1
	else 0
end
) as home_wins,
sum(case
	when m.home_goals<m.away_goals then 1
	else 0
end
) as away_wins,
sum(case
	when m.home_goals=m.away_goals then 1
	else 0
end
) as draws
from matches m
join seasons s
on m.season_id=s.season_id
group by s.season_id, s.season_name
order by s.season_name;

select
home_team_id,
count(*) as home_matches,
sum(home_goals) as home_goals_scored
from
matches m
group by home_team_id
order by home_team_id;

select
t.team_name,
count(*) as home_matches,
sum(home_goals) as home_goals_scored
from matches m
join teams t
on m.home_team_id=t.team_id
group by t.team_name
order by team_name;

select
t.team_name,
count(*) as away_matches,
sum(away_goals) as away_goals_scored
from matches m
join teams t
on m.away_team_id=t.team_id
group by t.team_name
order by t.team_name;

select
home.team_name as home_team,
m.home_goals,
away.team_name as away_team,
m.away_goals,
case
	when m.home_goals>m.away_goals then 1
	else 0
end as home_win,
case
	when m.home_goals<m.away_goals then 1
	else 0
end as away_win,
case
	when m.home_goals=m.away_goals then 1
	else 0
end as draw
from matches m
join teams home
on m.home_team_id=home.team_id
join teams away
on m.away_team_id=away.team_id
order by match_id;

select
t.team_name,
m.home_goals as goals_scored,
m.away_goals as goals_conceded
from
matches m
join teams t
on m.home_team_id=t.team_id

union all

select
t.team_name,
m.away_goals as goals_scored,
m.home_goals as goals_conceded
from matches m
join teams t
on m.away_team_id=t.team_id
order by team_name;

select
count(*) as total_matches,
sum(home_goals+away_goals) as total_goals,
round(avg(home_goals+away_goals), 2) as avg_goals_per_match
from matches
where season_id=1;

select
count(*) as total_matches,
sum(case
	when home_goals>away_goals then 1
	else 0
end
) as home_wins,

sum(case
	when away_goals>home_goals then 1
	else 0
end
) as away_wins,

sum(case
	when home_goals=away_goals then 1
	else 0
end
) as draws
from matches
where season_id=1;

SELECT
    COUNT(*) AS total_matches,

    SUM(home_goals + away_goals) AS total_goals,

    ROUND(AVG(home_goals + away_goals), 2) AS avg_goals_per_match,

    SUM(CASE
        WHEN home_goals > away_goals THEN 1
        ELSE 0
    END) AS home_wins,

    SUM(CASE
        WHEN away_goals > home_goals THEN 1
        ELSE 0
    END) AS away_wins,

    SUM(CASE
        WHEN home_goals = away_goals THEN 1
        ELSE 0
    END) AS draws

FROM matches
WHERE season_id = 1;

SELECT
    COUNT(*) AS total_matches,
    COUNT(DISTINCT season_id) AS total_seasons,
    COUNT(DISTINCT home_team_id) AS home_teams,
    COUNT(DISTINCT away_team_id) AS away_teams
FROM matches;

select
avg(home_goals+away_goals) as avg_goals
from matches;

select
max(home_goals+away_goals) as max_goals
from matches;
