# Classic Premier League | SQL Data Analytics

## Project Overview

A PostgreSQL data analytics project focused on historical
English Premier League football data.

The project demonstrates the end-to-end process of designing
a relational database, preparing raw data, validating data
quality and performing analytical queries using SQL.

The primary analysis focuses on the 2002/03 Premier League season.

## Project Objectives

- Design a structured relational database.
- Transform raw football data into analysis-ready records.
- Implement data integrity and quality checks.
- Analyze team performance and scoring patterns.
- Reconstruct league standings using SQL.
- Compare home and away performance.

## Technologies

- PostgreSQL
- SQL
- CSV
- Git & GitHub
- Relational Database Design

## Dataset Overview

| Metric | Value |
|---|---:|
| Season | 2002/03 |
| Teams | 20 |
| Matches | 380 |
| Total Goals | 1,000 |
| Average Goals per Match | 2.63 |
| Home Wins | 187 |
| Away Wins | 103 |
| Draws | 90 |

## Key Findings

- Home teams won 49.2% of all matches.
- Away teams won 27.1% of all matches.
- Draws accounted for 23.7% of all matches.
- An average of 2.63 goals were scored per match.
- Each team played 19 home and 19 away matches.

These descriptive findings were calculated from the source
dataset and do not establish causal relationships.

## Database Architecture

![Database ERD](docs/schema.svg)

The database uses a relational structure with dedicated
tables for teams, seasons, matches and staging data.

Primary keys, foreign keys and integrity constraints
support consistency and reliable analysis.

## SQL Skills Demonstrated

- DDL and DML
- Primary and foreign keys
- Data integrity constraints
- Data cleaning and normalization
- INNER and LEFT JOINs
- Aggregate functions
- CASE expressions
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- Rankings and running totals
- Data quality validation

## Repository Structure

    classic-premier-league-sql/
    |
    |-- analysis/
    |-- archive/
    |-- data/
    |-- data_quality/
    |-- database/
    |-- docs/
    |-- .gitignore
    |-- README.md
    |-- run_all.psql

| Directory | Description |
|---|---|
| database | Schema creation, seeding and data loading |
| analysis | SQL queries and analytical exercises |
| data | Dataset source and preparation instructions |
| data_quality | Data validation and integrity checks |
| docs | Database architecture documentation |
| archive | Original SQL development script |

## SQL Analysis

| Script | Analytical Focus |
|---|---|
| 01_basic_queries | Filtering and sorting |
| 02_joins | Relational data retrieval |
| 03_aggregations | Season and scoring summaries |
| 04_subqueries | Advanced filtering |
| 05_ctes | Reusable analytical transformations |
| 06_window_functions | Rankings and running totals |
| 07_league_standings | Points and goal difference |
| 08_home_away_analysis | Home and away performance |

## Data Quality

The project includes validation checks for:

- Duplicate match records
- Missing values
- Invalid scores
- Unmatched team names
- Match date consistency
- Fixture completeness

The source dataset was checked for 380 unique fixtures,
20 teams and 19 home and away matches per team.

## Data Source

Historical football data was obtained from
[Football-Data.co.uk](https://www.football-data.co.uk/).

The original and processed CSV files are not distributed
with this repository because redistribution permission
has not been confirmed.

See [Data Preparation Instructions](data/README.md)
to obtain and prepare the dataset.

## How to Run the Project

### Prerequisites

- PostgreSQL
- A PostgreSQL client such as pgAdmin, DBeaver or psql
- The prepared 2002/03 Premier League CSV file

### Execution Order

1. Create a new PostgreSQL database.
2. Run `database/01_create_tables.sql`.
3. Run `database/02_seed_data.sql`.
4. Prepare the dataset following `data/README.md`.
5. Import the prepared CSV into `match_staging`.
6. Run `data_quality/01_staging_validation.sql`.
7. Resolve any staging validation issues.
8. Run `database/03_load_matches.sql`.
9. Run `data_quality/02_matches_validation.sql`.
10. Execute the desired scripts in `analysis/`.

### Import Using psql

Run from the repository root after schema creation and seeding:

```sql
\copy match_staging (match_date, home_team, away_team, home_goals, away_goals) FROM 'data/season_2002_03_matches.csv' WITH (FORMAT csv, HEADER true)
```

Alternatively, after preparing the CSV, run:

```bash
psql -d YOUR_EMPTY_DATABASE -f run_all.psql
```

## Project Scope and Limitations

- The current dataset covers the 2002/03 season.
- The database includes six season labels for future expansion.
- The reported dataset metrics were calculated offline.
- The reorganized SQL scripts have been reviewed but have
  not yet been tested end-to-end in a fresh PostgreSQL database.
- The archive preserves the original development process
  and is not intended to be executed as a setup script.
- A synthetic ranking exercise is retained for SQL practice.

## Future Improvements

- Expand the database to additional Premier League seasons.
- Automate dataset preparation and ingestion.
- Develop advanced team performance metrics.
- Create interactive business intelligence dashboards.
- Add automated database validation tests.

## About This Project

This project was developed as part of a professional
data analytics portfolio, demonstrating practical skills
in SQL, PostgreSQL, relational database design, data
quality management and analytical problem-solving.