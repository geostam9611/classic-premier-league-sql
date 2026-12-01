-- Basic Queries
-- Read-only queries; run after loading match data.

select *
from teams;

select *
from teams
where team_name='Manchester United';

select *
from teams
where team_id=3;

select *
from teams t
order by team_name desc;

select *
from teams t
where team_id <=5
order by team_name desc;

select *
from teams
where team_name like 'Manchester%';

select *
from teams t
where team_id>2
and team_id<6;

select *
from teams t
where team_name='Arsenal'
or team_name='Manchester United';

select *
from teams t
where team_name like 'Manchester%'
or team_id=7
order by t.team_name;

select
match_id,
home_goals+away_goals as total_goals
from matches m
order by total_goals desc;

select
match_id,
home_goals+away_goals as total_goals
from matches m
order by
total_goals desc,
match_id asc;
