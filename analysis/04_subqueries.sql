-- Subqueries
-- Read-only queries; run after loading match data.

select
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches
where home_goals+away_goals>(
select avg(home_goals+away_goals)
from matches
);

select
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m
where home_goals+away_goals=(
select max(home_goals+away_goals)
from matches
);

select
team_id,
team_name
from teams
where team_id in (
select home_team_id
from matches m
where home_goals>=4
);

select
team_id,
team_name
from teams
where team_id in (
select away_team_id
from matches
where home_goals>=4
);

select
team_id,
team_name
from teams
where team_id not in(
select away_team_id
from matches m
where home_goals>=4
);

select
team_id,
team_name
from teams t
where exists(
select 1
from matches
where home_team_id=t.team_id
and home_goals>=4
);

select
team_id,
team_name
from teams t
where not exists(
select 1
from matches m
where
home_team_id=t.team_id
and home_goals>=4
);
