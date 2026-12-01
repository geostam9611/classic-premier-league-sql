# Match Data

## Data Source

The historical Premier League 2002/03 dataset originates from
[Football-Data.co.uk](https://www.football-data.co.uk/).

The original and processed CSV files are excluded from this
repository because redistribution permission has not been confirmed.

## Data Preparation

1. Visit https://www.football-data.co.uk/englandm.php
2. Download the Premier League CSV for the 2002/03 season.
3. Save it as `season_2002_03_original.csv` in this directory.
4. Extract the following columns in the specified order:

| Source column | Database column |
|---|---|
| Date | match_date |
| HomeTeam | home_team |
| AwayTeam | away_team |
| FTHG | home_goals |
| FTAG | away_goals |

5. Rename the columns using the database column names above.
6. Format dates as YYYY-MM-DD.
7. Save the resulting file as `season_2002_03_matches.csv`.

## Expected Dataset

- Season: 2002/03
- Competition: English Premier League
- Matches: 380
- Teams: 20

## Data Usage

This project was developed for educational and professional
portfolio purposes to demonstrate PostgreSQL, relational
database design and data analysis skills.

Users must obtain the dataset directly from the original
provider and comply with its data usage terms.
