-- League Standings
-- Read-only queries; run after loading match data.

select
season_name,
team_name,
count(*) as matches_played,
sum(goals_scored) as goals_scored,
sum(goals_conceded) as goals_conceded,
sum(goals_scored)-sum(goals_conceded) as goal_diff,
sum(win) as wins,
sum(loss) as losses,
sum(draw) as draws,
sum(win*3+draw) as points
from (
select
t.team_name,
s.season_name,
m.home_goals as goals_scored,
m.away_goals as goals_conceded,
case
	when m.home_goals>m.away_goals then 1
	else 0
end as win,
case
	when m.home_goals<m.away_goals then 1
	else 0
end as loss,
case
	when m.home_goals=m.away_goals then 1
	else 0
end as draw
from
matches m
join teams t
on m.home_team_id=t.team_id
join seasons s
on m.season_id=s.season_id

union all

select
t.team_name,
s.season_name,
m.away_goals as goals_scored,
m.home_goals as goals_conceded,
case
	when m.home_goals<m.away_goals then 1
	else 0
end as win,
case
	when m.home_goals>m.away_goals then 1
	else 0
end as loss,
case
	when m.home_goals=m.away_goals then 1
	else 0
end as draw
from matches m
join teams t
on m.away_team_id=t.team_id
join seasons s
on m.season_id=s.season_id
) as team_matches
group by season_name, team_name
order by season_name, points desc, goal_diff desc;
