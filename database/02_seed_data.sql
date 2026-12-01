-- Reference data; run once after schema creation. Original ID order retained.
BEGIN;
insert into teams (team_name)
values ('Arsenal'),
('Manchester United'),
('Liverpool'),
('Chelsea'),
('Manchester City'),
('Southampton'),
('Everton');

insert into seasons (season_name)
values
('2002/03'),
    ('2003/04'),
    ('2004/05'),
    ('2005/06'),
    ('2006/07');

insert into seasons (season_name)
values ('2007/08');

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

COMMIT;
