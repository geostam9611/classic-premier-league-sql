-- Joins
-- Read-only queries; run after loading match data.

select
m.match_id,
ht.team_name as home_team,
m.home_goals,
m.away_goals,
at.team_name as away_team
from matches m
join teams ht
on m.home_team_id=ht.team_id
join teams at
on away_team_id=at.team_id;

select
m.match_id,
s.season_name,
ht.team_name as home_team,
at.team_name as away_team,
m.home_goals,
m.away_goals
from matches m
join seasons s
on m.season_id=s.season_id
join teams ht
on m.home_team_id=ht.team_id
join teams at
on m.away_team_id=at.team_id
order by s.season_name,m.match_id;

select
seasons.season_name,
matches.match_id
from seasons
join matches
on seasons.season_id=matches.season_id;

select
home.team_name as home_team,
m.home_goals,
away.team_name as away_team,
m.away_goals
from matches m
join teams home
on m.home_team_id=home.team_id
join teams away
on m.away_team_id=away.team_id
order by m.match_id;

select
m.match_id,
s.season_name,
ht.team_name AS home_team,
at.team_name as away_team,
m.home_goals,
m.away_goals,
m.match_date
from matches m
join seasons s
on m.season_id=s.season_id
join teams ht
on m.home_team_id=ht.team_id
join teams at
on m.away_team_id=at.team_id
order by m.match_id;
