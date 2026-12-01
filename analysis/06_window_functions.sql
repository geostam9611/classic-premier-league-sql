-- Window Functions
-- Read-only queries; run after loading match data.

select
home_team_id,
home_goals,
sum(home_goals) over(partition by home_team_id) as total_home_goals
from matches m
order by home_team_id;

select
home_team_id,
match_date,
home_goals,
sum(home_goals) over(
partition by home_team_id
order by match_date
) as running_goals
from matches
order by home_team_id, match_date;

select
row_number() over(
order by match_date, match_id
)as match_number,
match_date,
home_team_id,
away_team_id,
home_goals,
away_goals
from matches m;

select
home_team_id,
match_date,
row_number() over(
partition by home_team_id
order by match_date, match_id
) as home_match_number
from matches
order by home_team_id, match_date, match_id;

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
) as standings(team_name, points);

select
home_team_id,
home_goals,
avg(home_goals) over(
partition by home_team_id
) as avg_home_goals
from matches m
order by home_team_id, match_date, match_id;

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
order by match_date, match_id;

select
match_date,
home_goals,
lead(home_goals) over(
order by match_date, match_id
) as next_home_goals
from matches m
where home_team_id=1
order by match_date, match_id;

select
match_date,
home_goals,
lag(home_goals) over(
order by match_date, match_id
) as next_home_goals,
home_goals-lag(home_goals) over(
order by match_date, match_id
) as goal_difference
from matches m
where home_team_id=1
order by match_date, match_id;

select
match_date,
home_goals,
first_value(home_goals) over(
order by match_date, match_id
)as first_home_goals
from matches m
where home_team_id=1
order by match_date, match_id;

select
match_date,
home_goals,
last_value(home_goals) over(
order by match_date, match_id
rows between unbounded preceding and unbounded following
)as last_home_goals
from matches m
where home_team_id=1
order by match_date, match_id;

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
order by match_date, match_id;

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
order by total_goals desc;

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
order by match_date, match_id;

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
order by match_date, match_id;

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

order by match_date, match_id;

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
