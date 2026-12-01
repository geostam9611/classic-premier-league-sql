-- Home Away Analysis
-- Read-only queries; run after loading match data.

select
t.team_name,
sum(m.home_goals) as home_goals
from matches m
join teams t
on m.home_team_id=t.team_id
group by t.team_id, t.team_name
order by home_goals desc;

select
t.team_name,
sum(m.away_goals) as away_goals
from matches m
join teams t
on m.away_team_id=t.team_id
group by t.team_id, t.team_name
order by away_goals desc;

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
home_goals-away_goals as home_away_difference
from team_totals
order by total_goals desc;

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
