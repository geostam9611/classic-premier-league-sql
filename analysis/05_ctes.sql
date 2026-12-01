-- Ctes
-- Read-only queries; run after loading match data.

with match_totals as (
select
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m
)
select *
from match_totals
where total_goals>=4
order by total_goals desc;

with match_totals as (
select
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m
)
select count(*) as matches_with_4plus_goals
from match_totals
where total_goals>=4;

with match_totals as (
select
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m
)
select avg(total_goals) as avg_goals
from match_totals;

with match_totals as (
select
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m
)
select
count(*) as total_matches,
count(*) filter (where total_goals>=4) as matches_with_4plus_goals,
count(*) filter (where total_goals>=6) as matches_with_6plus_goals,
avg(total_goals) as avg_goals
from match_totals;

with match_totals as (
select
match_id,
home_goals+away_goals as total_goals
from matches m
),
high_scoring_matches as (
select*
from match_totals
where total_goals>=4
)
select*
from high_scoring_matches;

with match_totals as (
select
match_id,
home_goals+away_goals as total_goals
from matches m
),
high_scoring_matches as (
select*
from match_totals
where total_goals>=6
)
select*
from high_scoring_matches
order by total_goals desc;

with match_totals as (
select
match_id,
home_goals+away_goals as total_goals
from matches m
)
select
total_goals,
count(*) as matches_count
from match_totals
group by total_goals
order by total_goals;

with match_totals as (
select
match_id,
home_goals+away_goals as total_goals
from matches m
)
select
total_goals,
count(*) as matches_count
from match_totals
group by total_goals
having count(*)>=50
order by total_goals;

with match_totals as (
select
match_id,
home_goals+away_goals as total_goals
from matches m
)
select
total_goals,
count(*) as matches_count
from match_totals
where total_goals>=2
group by total_goals
having count(*)>=50
order by total_goals;

with home_wins as (
select
home_team_id as team_id
from matches
where home_goals>away_goals
)
select
team_id,
count(*) as home_wins_count
from home_wins
group by team_id
having count(*)>=10
order by home_wins_count desc;

with home_wins as (
select
home_team_id as team_id
from matches m
where home_goals>away_goals
)
select
t.team_name,
count(*) as home_wins_count
from home_wins hw
join teams t
on hw.team_id=t.team_id
group by t.team_name
having count(*)>=10
order by home_wins_count desc;

with home_wins as (
select
home_team_id as team_id
from matches
where home_goals>away_goals
),
away_wins as (
select
away_team_id as team_id
from matches m
where home_goals<away_goals
),
all_wins as (
select
team_id
from home_wins
union all
select team_id
from away_wins
)
select
t.team_name,
count(*) as total_wins
from all_wins aw
join teams t
on aw.team_id=t.team_id
group by t.team_id, t.team_name
order by total_wins desc;

with team_goals as (
select
home_team_id as team_id,
home_goals as goals_scored,
away_goals as goals_conceded
from matches

union all

select
away_team_id as team_id,
away_goals as goals_scored,
home_goals as goals_conceded
from matches m
)
select*
from team_goals;

with team_goals as (
select
home_team_id as team_id,
home_goals as goals_scored,
away_goals as goals_conceded
from matches

union all

select
away_team_id as team_id,
away_goals as goals_scored,
home_goals as goals_conceded
from matches m
)
select
team_id,
sum(goals_scored) as total_goals_scored,
sum(goals_conceded) as total_goals_conceded
from team_goals
group by team_id
order by total_goals_scored desc;

with team_goals as (
select
home_team_id as team_id,
home_goals as goals_scored,
away_goals as goals_conceded
from matches

union all

select
away_team_id as team_id,
away_goals as goals_scored,
home_goals as goals_conceded
from matches m
),
team_totals as(
select
team_id,
sum(goals_scored) as total_goals_scored,
sum(goals_conceded) as total_goals_conceded
from team_goals
group by team_id
)
select
t.team_name,
tt.total_goals_scored,
tt.total_goals_conceded,
tt.total_goals_scored - tt.total_goals_conceded as goal_difference
from team_totals tt
join teams t
on tt.team_id=t.team_id
order by tt.total_goals_scored desc;

with team_goals as(
select
home_team_id as team_id,
home_goals as goals_scored
from matches

union all

select
away_team_id as team_id,
away_goals as goals_scored
from matches
)
select
t.team_name,
sum(tg.goals_scored) as total_goals
from team_goals tg
join teams t
on tg.team_id=t.team_id
group by t.team_id, t.team_name
order by total_goals desc;
