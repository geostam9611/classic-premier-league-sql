-- Staging Validation
-- Read-only queries; run after loading match data.

select count(*) as total_matches
from match_staging;

select
count(*) as total_rows,
count(match_date) as rows_with_match_date,
count(home_team) as rows_with_home_team,
count(away_team) as rows_with_away_teams,
count(home_goals) as rows_with_home_goals,
count(away_goals) as rows_with_away_goal
from match_staging;

select distinct s.home_team as unmatched_team
from match_staging s
where not exists(
select 1
from teams t
where t.team_name=case s.home_team
when 'Man City' then 'Manchester City'
when 'Man United' then 'Manchester United'
else s.home_team
end
)
union
select distinct s.away_team as unmatched_team
from match_staging s
where not exists(
select 1
from teams t
where t.team_name=case s.away_team
when 'Man City' then 'Manchester City'
when 'Man United' then 'Manchester United'
else s.away_team
end
);

select
match_date,
home_team,
away_team,
count(*) as duplicate_count
from match_staging
group by
match_date,
home_team,
away_team
having count(*)>1;
