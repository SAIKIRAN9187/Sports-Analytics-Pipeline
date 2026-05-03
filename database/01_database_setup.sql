CREATE DATABASE IPL;
USE IPL;
-- Teams
CREATE TABLE teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50),
    city VARCHAR(50),
    founded_year INT
);

-- Players
CREATE TABLE players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(100),
    team_id INT,
    role VARCHAR(30),        -- 'Batsman', 'Bowler', 'All-rounder', 'Wicket-keeper'
    nationality VARCHAR(50),
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

-- Matches
CREATE TABLE matches (
    match_id INT PRIMARY KEY,
    season_year INT,
    team1_id INT,
    team2_id INT,
    winner_id INT,
    venue VARCHAR(100),
    match_date DATE,
    FOREIGN KEY (team1_id) REFERENCES teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES teams(team_id),
    FOREIGN KEY (winner_id) REFERENCES teams(team_id)
);

-- Batting Stats (per player per match)
CREATE TABLE batting_stats (
    stat_id INT PRIMARY KEY,
    match_id INT,
    player_id INT,
    runs_scored INT,
    balls_faced INT,
    fours INT,
    sixes INT,
    is_out BOOLEAN,
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
);

-- Bowling Stats (per player per match)
CREATE TABLE bowling_stats (
    stat_id INT PRIMARY KEY,
    match_id INT,
    player_id INT,
    overs_bowled DECIMAL(4,1),
    runs_given INT,
    wickets INT,
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
);

-- Teams
INSERT INTO teams 
(team_id, team_name, city, founded_year)
VALUES
(1, 'Mumbai Indians', 'Mumbai', 2008),
(2, 'Chennai Super Kings', 'Chennai', 2008),
(3, 'Royal Challengers Bangalore', 'Bangalore', 2008);

select * from players;

-- Players
INSERT INTO players VALUES (1, 'Rohit Sharma', 1, 'Batsman', 'Indian');
INSERT INTO players VALUES (2, 'Jasprit Bumrah', 1, 'Bowler', 'Indian');
INSERT INTO players VALUES (3, 'MS Dhoni', 2, 'Wicket-keeper', 'Indian');
INSERT INTO players VALUES (4, 'Ravindra Jadeja', 2, 'All-rounder', 'Indian');
INSERT INTO players VALUES (5, 'Virat Kohli', 3, 'Batsman', 'Indian');

-- Matches
INSERT INTO matches VALUES (1, 2023, 1, 2, 1, 'Wankhede Stadium', '2023-04-10');
INSERT INTO matches VALUES (2, 2023, 2, 3, 2, 'Chepauk Stadium', '2023-04-14');
INSERT INTO matches VALUES (3, 2023, 1, 3, 3, 'Chinnaswamy Stadium', '2023-04-18');

-- Batting Stats
INSERT INTO batting_stats VALUES (1, 1, 1, 85, 60, 8, 3, TRUE);   -- Rohit in match 1
INSERT INTO batting_stats VALUES (2, 1, 3, 40, 35, 3, 1, TRUE);   -- Dhoni in match 1
INSERT INTO batting_stats VALUES (3, 2, 5, 72, 50, 6, 2, TRUE);   -- Kohli in match 2
INSERT INTO batting_stats VALUES (4, 3, 5, 100, 65, 9, 5, FALSE); -- Kohli in match 3
INSERT INTO batting_stats VALUES (5, 3, 1, 55, 40, 5, 2, TRUE);   -- Rohit in match 3

-- Bowling Stats
INSERT INTO bowling_stats VALUES (1, 1, 2, 4.0, 22, 2);  -- Bumrah in match 1
INSERT INTO bowling_stats VALUES (2, 2, 4, 4.0, 30, 1);  -- Jadeja in match 2
INSERT INTO bowling_stats VALUES (3, 3, 2, 4.0, 18, 3);  -- Bumrah in match 3

select
     p.player_name,
     p.role,
     t.team_name,
     t.city
from players p 
inner join teams t
on p.team_id = t.team_id;

select 
     p.player_name,
     bs.runs_scored,
     bs.sixes
from players p
inner join batting_stats bs
on p.player_id = bs.player_id;

select 
     p.player_name,
     bs.wickets,
     bs.stat_id
     
from players p
inner join bowling_stats bs
on p.player_id = bs.player_id;

create view tournament_leaderboard as 
select 
     p.player_name,
     sum(bs.runs_scored) as total_runs,
     sum(bs.sixes) as total_sixes
from players p
inner join batting_stats bs
on p.player_id = bs. player_id
group by p.player_name
order by total_runs desc;
     

create view tournament_leaderboard_wickets as 
select 
     p.player_name,
     sum(bs.wickets) as total_wickets
     
from players p
inner join bowling_stats bs
on p.player_id = bs. player_id
group by p.player_name
order by total_wickets desc;

alter table batting_stats
add column strike_rate decimal (5,2);

alter table bowling_stats
add column economy decimal (4,2);

update batting_stats
set strike_rate = (runs_scored / balls_faced) * 100;

update bowling_stats
set economy = (runs_given / overs_bowled);

set sql_safe_updates = 0;

select player_id, runs_scored, balls_faced, strike_rate
from batting_stats;

select 
     p.player_name,
     bs.runs_scored,
     bs.balls_faced,
     (bs.runs_scored / bs.balls_faced ) * 100 as strike_rate
from players p
inner join batting_stats bs 
on p.player_id = bs. player_id;

select 
    p.player_name,
    bs.runs_given,
    bs.overs_bowled,
    (bs. runs_given / bs. overs_bowled) as economy   
from players p
inner join bowling_stats bs
on p.player_id = bs. player_id;

select * from tournament_leaderboard;
