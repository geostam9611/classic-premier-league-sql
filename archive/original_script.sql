select 'Classic Premier League'

create table teams(
team_id serial primary key, 
team_name varchar(100) not null
);

select *
from teams;

insert into teams (team_name)
values ('Arsenal'),
('Manchester United'),
('Liverpool'),
('Chelsea'),
('Manchester City'),
('Southampton'),
('Everton');


select *
from teams;

select *
from teams
where team_name='Manchester United'

select *
from teams
where team_id=3;


select *
from teams t 
order by team_name desc


select *
from teams t 
where team_id <=5
order by team_name desc


select *
from teams
where team_name like 'Manchester%';


select *
from teams t 
where team_id>2
and team_id<6


select *
from teams t 
where team_name='Arsenal'
or team_name='Manchester United'

select *
from teams t 
where team_name like 'Manchester%'
or team_id=7
order by t.team_name 

select *
from teams t 



create table if not exists seasons(
season_id serial primary key,
season_name varchar(20) not null 
);

insert into seasons (season_name)
values
('2002/03'),
    ('2003/04'),
    ('2004/05'),
    ('2005/06'),
    ('2006/07')
on conflict (season_name) do nothing;

select *
from seasons

update seasons
set season_id=case season_name
when '2002/03' then 1
when '2003/04' then 2
when '2004/05' then 3
when '2005/06' then 4
when '2006/07' then 5
end;

select *
from seasons

select setval(
pg_get_serial_sequence('seasons','season_id'),
5
);

select *
from seasons

insert into seasons (season_name)
values ('2007/08');

select *
from seasons

create table if not exists matches(
match_id serial primary key,
season_id int not null,
home_team_id int not null,
away_team_id int not null,
home_goals int not null,
away_goals int not null,

foreign key (season_id) references seasons(season_id),
foreign key (home_team_id) references teams(team_id),
foreign key (away_team_id) references teams(team_id)

);


select *
from matches

insert into matches (season_id,home_team_id,away_team_id,home_goals,away_goals)
values
(1, 1, 2, 2, 1),
    (1, 3, 4, 1, 1),
    (2, 2, 1, 0, 0),
    (2, 4, 3, 3, 1);

select *
from matches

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


select *
from matches m
where home_goals is null
or away_goals is null;


select count(*) as missing_scores_matches
from matches m
where home_goals is null
or away_goals is null;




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
m.away_goals
from matches m 
join teams home
on m.home_team_id=home.team_id 
join teams away
on m.away_team_id=away.team_id 
order by m.match_id;

select
    match_id,
    season_id,
    home_team_id,
    away_team_id,
    home_goals,
    away_goals
FROM matches m 
ORDER BY match_id;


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


select*
from matches m 
order by match_id;

alter table matches 
add column match_date date;

select *
from matches 
order by match_date;

select*
from teams t 
order by team_id;

select*
from seasons s 
order by season_id;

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


select*
from seasons s 
order by s.season_id 

update matches m 
set season_id=1
where match_id in(3,4)


update matches m 
set home_goals=2,
away_goals=2
where match_id=1


update matches
set home_goals=1,
away_goals=0
where match_id=2


update matches m 
set home_goals=2,
away_goals=0
where match_id=3

update matches m 
set home_goals=2,
away_goals=0
where match_id=4


update matches
set away_goals=1
where match_id=4;

update matches m 
set match_date='2003-04-16'
where match_id=1

update matches m 
set match_date='2002-10-06'
where match_id=2

update matches m 
set match_date='2002-12-07'
where match_id=3

update matches m 
set match_date='2003-05-11'
where match_id=4


select 
count(*) as total_macthes,
count(match_date) as matches_with_date
from matches m 


select*
from teams t 
order by team_name


INSERT INTO teams (team_name)
VALUES
    ('Aston Villa'),
    ('Birmingham'),
    ('Blackburn'),
    ('Bolton'),
    ('Charlton'),
    ('Fulham'),
    ('Leeds'),
    ('Middlesbrough'),
    ('Newcastle'),
    ('Sunderland'),
    ('Tottenham'),
    ('West Brom'),
    ('West Ham');

select*
from seasons s 
order by season_id


SELECT
    match_id,
    season_id,
    home_team_id,
    away_team_id,
    home_goals,
    away_goals,
    match_date
FROM matches
ORDER BY match_id;

create table match_staging(
match_date DATE,
    home_team VARCHAR(50),
    away_team VARCHAR(50),
    home_goals INTEGER,
    away_goals INTEGER)


select*
from match_staging

truncate table match_staging


select column_name,data_type
from information_schema.columns
where table_name='match_staging'
and table_schema='public'
order by ordinal_position


drop table match_staging


CREATE TABLE match_staging (
    match_date DATE,
    home_team VARCHAR(50),
    away_team VARCHAR(50),
    home_goals INTEGER,
    away_goals INTEGER
);

select count(*) as total_matches
from match_staging

select 
count(*) as total_rows,
count(match_date) as rows_with_match_date,
count(home_team) as rows_with_home_team,
count(away_team) as rows_with_away_teams,
count(home_goals) as rows_with_home_goals,
count(away_goals) as rows_with_away_goal
from match_staging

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
)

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
having count(*)>1

select 
m.match_id,
m.match_date,
ht.team_name as home_team,
at.team_name as away_team,
m.home_goals,
m.away_goals
from matches m
join teams ht
on m.home_team_id=ht.team_id 
join teams at
on m.away_team_id=at.team_id 
where m.season_id=1
order by m.match_date 


select 
match_date,
home_team,
away_team,
home_goals,
away_goals
from match_staging ms 
where 
(home_team='Arsenal' and away_team='Man United')
OR (home_team = 'Liverpool' AND away_team = 'Chelsea')
    OR (home_team = 'Man United' AND away_team = 'Arsenal')
    OR (home_team = 'Chelsea' AND away_team = 'Liverpool')
order by match_date

select count(*) as existing_matches
from matches m 
where season_id=1


insert into matches(
season_id,
home_team_id,
away_team_id,
home_goals,
away_goals,
match_date
)
select 
1,
ht.team_id,
at.team_id,
s.home_goals,
s.away_goals,
s.match_date
from match_staging s
join teams ht
on ht.team_name=case s.home_team
when 'Man City' then 'Manchster City'
when 'Man United' then 'Manchester United'
else s.home_team
end 
join teams at
on at.team_name=case s.away_team
WHEN 'Man City' THEN 'Manchester City'
WHEN 'Man United' THEN 'Manchester United'
else s.away_team
end 
where not exists(
select 1
from matches m 
where m.season_id=1
and m.match_date=s.match_date
and m.home_team_id=ht.team_id 
and m.away_team_id=at.team_id 
)


select count(*) as total_matches
from matches m
where season_id=1


INSERT INTO matches (
    season_id,
    home_team_id,
    away_team_id,
    home_goals,
    away_goals,
    match_date
)
SELECT
    1,
    ht.team_id,
    at.team_id,
    s.home_goals,
    s.away_goals,
    s.match_date
FROM match_staging s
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
    WHERE m.season_id = 1
      AND m.match_date = s.match_date
      AND m.home_team_id = ht.team_id
      AND m.away_team_id = at.team_id
);

select 
s.season_name,
count(m.match_id) as total_matches
from seasons s 
join matches m 
on s.season_id=m.season_id 
where s.season_id=1
group by s.season_name

select 
count(*) as total_matches,
sum(home_goals+away_goals) as total_goals,
round(avg(home_goals+away_goals), 2) as avg_goals_per_match
from matches
where season_id=1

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
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches
where home_goals+away_goals>(
select avg(home_goals+away_goals)
from matches
)

select 
match_id,
home_goals+away_goals as total_goals
from matches m 
order by total_goals desc

select 
match_id,
home_goals+away_goals as total_goals
from matches m 
order by 
total_goals desc,
match_id asc

select 
max(home_goals+away_goals) as max_goals
from matches

select 
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m 
where home_goals+away_goals=(
select max(home_goals+away_goals)
from matches
)

select 
team_id,
team_name
from teams
where team_id in (
select home_team_id
from matches m 
where home_goals>=4
)

select 
team_id,
team_name
from teams
where team_id in (
select away_team_id
from matches
where home_goals>=4
)


select 
team_id,
team_name
from teams
where team_id not in(
select away_team_id
from matches m 
where home_goals>=4
)

select 
team_id,
team_name
from teams t 
where exists(
select 1
from matches
where home_team_id=t.team_id
and home_goals>=4
)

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
)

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
order by total_goals desc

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
where total_goals>=4


with match_totals as (
select 
match_id,
home_goals,
away_goals,
home_goals+away_goals as total_goals
from matches m 
)
select avg(total_goals) as avf_goals
from match_totals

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
from match_totals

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
from high_scoring_matches


to groupwith match_totals as (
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
order by total_goals desc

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
order by total_goals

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
order by total_goals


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
order by total_goals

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
order by home_wins_count desc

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
order by home_wins_count desc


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
order by total_wins desc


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
from team_goals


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
order by total_goals_scored desc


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
order by tt.total_goals_scored desc


select 
home_team_id,
home_goals,
sum(home_goals) over(partition by home_team_id) as total_home_goals
from matches m 
order by home_team_id

select 
home_team_id,
match_date,
home_goals,
sum(home_goals) over(
partition by home_team_id
order by match_date
) as running_goals
from matches
order by home_team_id, match_date




select 
row_number() over(
order by match_date, match_id
)as match_number,
match_date,
home_team_id,
away_team_id,
home_goals,
away_goals
from matches m


select 
home_team_id,
match_date,
row_number() over(
partition by home_team_id
order by match_date, match_id
) as home_match_number
from matches 
order by home_team_id, match_date, match_id

select 
team_name,
points,
dense_rank() over(
order by points desc
) as team_rank
from(
values
('Arsenal', 78),
        ('Manchester United', 77),
        ('Chelsea', 67),
        ('Liverpool', 67),
        ('Everton', 59)
) as standings(team_name, points)


select 
home_team_id,
home_goals,
avg(home_goals) over(
partition by home_team_id
) as avg_home_goals
from matches m 
order by home_team_id, match_date, match_id



SELECT
    away_team_id,
    away_goals,
    AVG(away_goals) OVER (
        PARTITION BY away_team_id
    ) AS avg_away_goals
FROM matches
ORDER BY away_team_id, match_date, match_id;


select 
match_date,
home_goals,
lag(home_goals,2,0) over(
order by match_date, match_id
) as previous_home_goals
from matches m 
where home_team_id=1
order by match_date, match_id


select 
match_date,
home_goals,
lead(home_goals) over(
order by match_date, match_id
) as previous_home_goals
from matches m 
where home_team_id=1
order by match_date, match_id


select 
match_date,
home_goals,
lag(home_goals) over(
order by match_date, match_id
) as previous_home_goals,
home_goals-lag(home_goals) over(
order by match_date, match_id
) as goal_differnce
from matches m 
where home_team_id=1
order by match_date, match_id


select 
match_date,
home_goals,
first_value(home_goals) over(
order by match_date, match_id
)as first_home_goals
from matches m 
where home_team_id=1
order by match_date, match_id


select 
match_date,
home_goals,
last_value(home_goals) over(
order by match_date, match_id
rows between unbounded preceding and unbounded following
)as first_home_goals
from matches m 
where home_team_id=1
order by match_date, match_id

select 
match_date,
home_goals,

first_value(home_goals) over(
order by match_date, match_id
)as first_match_goals,

last_value(home_goals) over(
order by match_date, match_id
rows between unbounded preceding and unbounded following
) as last_match_goals,

lag(home_goals) over(
order by match_date, match_id
) as previous_match_goals

from matches
where home_team_id=1
order by match_date, match_id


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
order by total_goals desc




with team_goals as (
select 
home_team_id as team_id,
home_goals as goals_scored
from matches 

union all 

select
away_team_id as team_id,
away_goals as goals_scored
from matches 
),
team_totals as(
select 
t.team_name,
sum(tg.goals_scored) as total_goals
from team_goals tg 
join teams t
on tg.team_id=t.team_id 
group by t.team_id, t.team_name
)
select 
team_name,
total_goals,
ntile(4) over(
order by total_goals desc
) as goals_group
from team_totals 
order by total_goals desc


WITH team_goals AS (
    SELECT
        season_id,
        home_team_id AS team_id,
        home_goals AS goals_scored
    FROM matches

    UNION ALL

    SELECT
        season_id,
        away_team_id AS team_id,
        away_goals AS goals_scored
    FROM matches
),
team_totals AS (
    SELECT
        season_id,
        t.team_name,
        SUM(tg.goals_scored) AS total_goals
    FROM team_goals tg
    JOIN teams t
        ON tg.team_id = t.team_id
    GROUP BY season_id, t.team_id, t.team_name
)

SELECT
    season_id,
    team_name,
    total_goals,
    NTILE(4) OVER (
        PARTITION BY season_id
        ORDER BY total_goals DESC
    ) AS goal_group
FROM team_totals
ORDER BY season_id, total_goals DESC;


WITH team_goals AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals_scored
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals_scored
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(tg.goals_scored) AS total_goals
    FROM team_goals tg
    JOIN teams t
        ON tg.team_id = t.team_id
    GROUP BY t.team_id, t.team_name
)

SELECT
    team_name,
    total_goals,
    PERCENT_RANK() OVER (
        ORDER BY total_goals DESC
    ) AS relative_position
FROM team_totals
ORDER BY total_goals DESC;


WITH team_goals AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals_scored
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals_scored
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(tg.goals_scored) AS total_goals
    FROM team_goals tg
    JOIN teams t
        ON tg.team_id = t.team_id
    GROUP BY t.team_id, t.team_name
)

SELECT
    team_name,
    total_goals,
    CUME_DIST() OVER (
        ORDER BY total_goals DESC
    ) AS cumulative_distribution
FROM team_totals
ORDER BY total_goals DESC;


WITH team_goals AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals_scored
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals_scored
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(tg.goals_scored) AS total_goals
    FROM team_goals tg
    JOIN teams t
        ON tg.team_id = t.team_id
    GROUP BY t.team_id, t.team_name
)

SELECT
    team_name,
    total_goals,

    NTILE(4) OVER (
        ORDER BY total_goals DESC
    ) AS goal_group,

    PERCENT_RANK() OVER (
        ORDER BY total_goals DESC
    ) AS percent_rank,

    CUME_DIST() OVER (
        ORDER BY total_goals DESC
    ) AS cumulative_distribution

FROM team_totals
ORDER BY total_goals DESC;



WITH team_goals AS (
    SELECT
        season_id,
        home_team_id AS team_id,
        home_goals AS goals_scored
    FROM matches

    UNION ALL

    SELECT
        season_id,
        away_team_id AS team_id,
        away_goals AS goals_scored
    FROM matches
),
team_totals AS (
    SELECT
        tg.season_id,
        t.team_name,
        SUM(tg.goals_scored) AS total_goals
    FROM team_goals tg
    JOIN teams t
        ON tg.team_id = t.team_id
    GROUP BY tg.season_id, t.team_id, t.team_name
)
SELECT
    season_id,
    team_name,
    total_goals,
    ROW_NUMBER() OVER (
        PARTITION BY season_id
        ORDER BY total_goals DESC
    ) AS team_number
FROM team_totals
ORDER BY season_id, total_goals DESC;



SELECT
    t.team_name,
    m.match_date,
    m.home_goals,

    NTH_VALUE(m.home_goals, 2) OVER (
        PARTITION BY m.home_team_id
        ORDER BY m.home_goals DESC, m.match_date, m.match_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS second_best_home_goals

FROM matches m
JOIN teams t
    ON m.home_team_id = t.team_id

ORDER BY
    t.team_name,
    m.home_goals DESC,
    m.match_date,
    m.match_id;





select 
match_date,
home_goals,
away_goals,

lag(home_goals) over(
order by match_date,match_id
) as previous_home_goals,

lead(home_goals) over(
order by match_date, match_id
) as next_home_goals

from matches
where home_team_id=1
order by match_date, match_id




select 
match_date,
home_goals,

lag(home_goals) over(
order by match_date, match_id
)as previous_home_goals,

home_goals-lag(home_goals) over(
order by match_date, match_id
) as goal_change

from matches
where home_team_id=1
order by match_date, match_id


select 
team_name,
match_date,
home_goals,

count(*) over(
partition by home_team_id
) as total_home_matches

from matches
join teams 
on matches.home_team_id=teams.team_id
where home_team_id=1

order by match_date, match_id



SELECT
    t.team_name,
    m.match_date,
    m.home_goals,

    COUNT(*) OVER (
        PARTITION BY m.home_team_id
    ) AS total_home_matches

FROM matches m
JOIN teams t
    ON m.home_team_id = t.team_id

ORDER BY
    t.team_name,
    m.match_date,
    m.match_id;




select 
t.team_name,
sum(m.home_goals) as home_goals
from matches m 
join teams t 
on m.home_team_id=t.team_id 
group by t.team_id, t.team_name 
order by home_goals desc


select 
t.team_name,
sum(m.away_goals) as away_goals
from matches m 
join teams t 
on m.away_team_id=t.team_id 
group by t.team_id, t.team_name 
order by away_goals desc


with team_performance as(
select 
home_team_id as team_id,
home_goals as goals,
'Home' as venue
from matches m 

union all 

select 
away_team_id as team_id,
away_goals as goals,
'Away' as venue
from matches m 
),
team_totals as (
select 
t.team_name,
sum(case when tp.venue='Home' then tp.goals else 0 end) as home_goals,
sum(case when tp.venue='Away' then tp.goals else 0 end) as away_goals,
sum(tp.goals) as total_goals
from team_performance tp 
join teams t
on tp.team_id=t.team_id 
group by t.team_id, t.team_name 
)
select 
team_name,
home_goals,
away_goals,
total_goals,
home_goals-away_goals as home_away_differnce 
from team_totals
order by total_goals desc



WITH team_performances AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals,
        'Home' AS venue
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals,
        'Away' AS venue
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(CASE WHEN tp.venue = 'Home' THEN tp.goals ELSE 0 END) AS home_goals,
        SUM(CASE WHEN tp.venue = 'Away' THEN tp.goals ELSE 0 END) AS away_goals,
        SUM(tp.goals) AS total_goals
    FROM team_performances tp
    JOIN teams t
        ON tp.team_id = t.team_id
    GROUP BY
        t.team_id,
        t.team_name
),
team_differences AS (
    SELECT
        *,
        home_goals - away_goals AS home_away_difference
    FROM team_totals
)
SELECT
    team_name,
    home_goals,
    away_goals,
    home_away_difference,
    RANK() OVER (
        ORDER BY home_away_difference DESC
    ) AS home_advantage_rank
FROM team_differences
ORDER BY home_advantage_rank;



WITH team_performances AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals,
        'Home' AS venue
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals,
        'Away' AS venue
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(CASE WHEN tp.venue = 'Home' THEN tp.goals ELSE 0 END) AS home_goals,
        SUM(CASE WHEN tp.venue = 'Away' THEN tp.goals ELSE 0 END) AS away_goals
    FROM team_performances tp
    JOIN teams t
        ON tp.team_id = t.team_id
    GROUP BY
        t.team_id,
        t.team_name
)
SELECT
    team_name,
    home_goals,
    away_goals,
    home_goals + away_goals AS total_goals,
    ROUND(
        100.0 * home_goals / NULLIF(home_goals + away_goals, 0),
        2
    ) AS home_goal_percentage
FROM team_totals
ORDER BY home_goal_percentage DESC;


WITH team_performances AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals,
        'Home' AS venue
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals,
        'Away' AS venue
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(CASE WHEN tp.venue = 'Home' THEN tp.goals ELSE 0 END) AS home_goals,
        SUM(CASE WHEN tp.venue = 'Away' THEN tp.goals ELSE 0 END) AS away_goals
    FROM team_performances tp
    JOIN teams t
        ON tp.team_id = t.team_id
    GROUP BY
        t.team_id,
        t.team_name
),
team_comparison AS (
    SELECT
        team_name,
        home_goals,
        away_goals,
        home_goals - away_goals AS home_away_difference,
        ROUND(
            100.0 * home_goals / NULLIF(home_goals + away_goals, 0), 2
        ) AS home_percentage
    FROM team_totals
)
SELECT
    team_name,
    home_goals,
    away_goals,
    home_away_difference,
    home_percentage,
    RANK() OVER (
        ORDER BY home_away_difference DESC
    ) AS home_advantage_rank
FROM team_comparison
ORDER BY home_advantage_rank;



WITH team_performances AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals,
        'Home' AS venue
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals,
        'Away' AS venue
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(CASE WHEN tp.venue = 'Home' THEN tp.goals ELSE 0 END) AS home_goals,
        SUM(CASE WHEN tp.venue = 'Away' THEN tp.goals ELSE 0 END) AS away_goals
    FROM team_performances tp
    JOIN teams t
        ON tp.team_id = t.team_id
    GROUP BY
        t.team_id,
        t.team_name
),
team_analysis AS (
    SELECT
        team_name,
        home_goals,
        away_goals,
        home_goals + away_goals AS total_goals,
        home_goals - away_goals AS home_away_difference,
        ROUND(
            100.0 * home_goals / NULLIF(home_goals + away_goals, 0),
            2
        ) AS home_percentage
    FROM team_totals
)
SELECT
    team_name,
    home_goals,
    away_goals,
    total_goals,
    home_away_difference,
    home_percentage,
    PERCENT_RANK() OVER (
        ORDER BY home_away_difference DESC
    ) AS relative_home_advantage
FROM team_analysis
ORDER BY home_away_difference DESC;





WITH team_performances AS (
    SELECT
        home_team_id AS team_id,
        home_goals AS goals,
        'Home' AS venue
    FROM matches

    UNION ALL

    SELECT
        away_team_id AS team_id,
        away_goals AS goals,
        'Away' AS venue
    FROM matches
),
team_totals AS (
    SELECT
        t.team_name,
        SUM(CASE WHEN tp.venue = 'Home' THEN tp.goals ELSE 0 END) AS home_goals,
        SUM(CASE WHEN tp.venue = 'Away' THEN tp.goals ELSE 0 END) AS away_goals
    FROM team_performances tp
    JOIN teams t
        ON tp.team_id = t.team_id
    GROUP BY
        t.team_id,
        t.team_name
),
team_comparison AS (
    SELECT
        team_name,
        home_goals,
        away_goals,
        home_goals - away_goals AS home_away_difference
    FROM team_totals
)
SELECT
    team_name,
    home_away_difference,
    RANK() OVER (
        ORDER BY home_away_difference DESC
    ) AS rank_position,
    DENSE_RANK() OVER (
        ORDER BY home_away_difference DESC
    ) AS dense_rank_position,
    PERCENT_RANK() OVER (
        ORDER BY home_away_difference DESC
    ) AS percent_rank,
    CUME_DIST() OVER (
        ORDER BY home_away_difference DESC
    ) AS cumulative_distribution
FROM team_comparison
ORDER BY home_away_difference DESC;







WITH team_home_goals AS (
    SELECT
        home_team_id AS team_id,
        SUM(home_goals) AS home_goals
    FROM matches
    GROUP BY home_team_id
),
team_averages AS (
    SELECT
        t.team_name,
        thg.home_goals,
        AVG(thg.home_goals) OVER () AS league_average
    FROM team_home_goals thg
    JOIN teams t
        ON thg.team_id = t.team_id
)
SELECT
    team_name,
    home_goals,
    ROUND(league_average, 2) AS league_average,
    ROUND(home_goals - league_average, 2) AS difference_from_average,
    CASE
        WHEN home_goals > league_average THEN 'Above Average'
        WHEN home_goals < league_average THEN 'Below Average'
        ELSE 'Equal to Average'
    END AS performance
FROM team_averages
ORDER BY difference_from_average DESC;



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
























