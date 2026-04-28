create database huhu;
use huhu;

-- Câu1: BẢNG
-- 1. Bảng Games
CREATE TABLE Games (
    game_id VARCHAR(5) PRIMARY KEY,
    game_name VARCHAR(100) NOT NULL UNIQUE,
    genre VARCHAR(50) NOT NULL,
    developer VARCHAR(100) NOT NULL
); 

-- 2. Bảng Matches
CREATE TABLE Matches (
    match_id VARCHAR(5) PRIMARY KEY,
    game_id VARCHAR(5) NOT NULL,
    arena_name VARCHAR(50) NOT NULL,
    start_time DATETIME NOT NULL,
    entry_fee DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

-- 3. Bảng Players
CREATE TABLE Players (
    player_id VARCHAR(5) PRIMARY KEY,
    nickname VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    rank_level VARCHAR(50) NOT NULL
);

-- 4. Bảng Registrations
CREATE TABLE Registrations (
    reg_id INT AUTO_INCREMENT PRIMARY KEY,
    match_id VARCHAR(5) NOT NULL,
    player_id VARCHAR(5) NOT NULL,
    team_name VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    -- Ràng buộc UNIQUE để một người chơi không đăng ký 2 lần vào cùng 1 trận
    UNIQUE (match_id, player_id) 
);
INSERT INTO Games (game_id, game_name, genre, developer) VALUES
('G01', 'League of Legends', 'MOBA', 'Riot'),
('G02', 'Valorant', 'FPS', 'Riot'),
('G03', 'DOTA 2', 'MOBA', 'Valve'),
('G04', 'CS2', 'FPS', 'Valve');

INSERT INTO Matches (match_id, game_id, arena_name, start_time, entry_fee) VALUES
('S01', 'G01', 'Stadium A', '2025-11-10 18:00:00', 500000.00),
('S02', 'G02', 'Studio B', '2025-11-10 20:00:00', 300000.00),
('S03', 'G01', 'Stadium A', '2025-11-11 09:00:00', 200000.00),
('S04', 'G04', 'Online Server', '2025-11-12 14:00:00', 150000.00);

INSERT INTO Players (player_id, nickname, email, rank_level) VALUES
('P01', 'Faker', 'faker@t1.com', 'Challenger'),
('P02', 'TenZ', 'tenz@sentinels.com', 'Radiant'),
('P03', 'S1mple', 'simple@navi.com', 'Global Elite');

-- Cột reg_id là AUTO_INCREMENT nên không cần điền giá trị thủ công
INSERT INTO Registrations (match_id, player_id, team_name, status) VALUES
('S01', 'P01', 'T1', 'Confirmed'),
('S02', 'P02', 'Sentinels', 'Confirmed'),
('S01', 'P03', 'NAVI', 'Canceled'),
('S04', 'P01', 'T1', 'Confirmed'),
('S03', 'P02', 'MixTeam', 'Pending');

-- Câu 3: 
update Matches
set entry_fee = entry_fee*1.15
where match_id = 'S01';

-- Câu 4:
update Players
set rank_level ='Legendary'
where nickname= 'Faker';

-- Câu 5:
delete from Registrations 
where status = 'Canceled';

-- Câu 6: 
alter table Matches
add constraint chk_entry_fee check(entry_fee>=0);

-- Câu 7: 
alter table Registrations 
alter column status set default 'Pending';

-- Câu 8:
alter table players
add nationality varchar(50);

-- Câu 9:
select *from Games
where genre= 'MOBA';

-- Câu 10:
select nickname, email from players 
where nickname like '%e%';

-- Câu 11:
select match_id, arena_name, start_time from matches
order by start_time DESC;

-- Câu 12:
select *from Matches
order by entry_fee ASC
limit 3;

-- Câu 13:
select game_name, genre from Games
limit 2 offset 1;

-- Câu 14: 
update Matches
set entry_fee = entry_fee*0.8
where arena_name='Online Server';

-- Câu 15:
update Players
set nickname= upper(nickname);
     
-- Câu 16:
delete from Registrations 
where match_id IN (select match_id from Matches where entry_fee=0);
delete from Matches 
where entry_fee = 0;

-- Câu 17: 
select r.reg_id, p.nickname, g.game_name,r.team_name 
from Registrations r 
join Players p on r.player_id= p.player_id
join Matches m on r.match_id=m.match_id
join Games g on m.game_id=g.game_id
where r.status = 'Confirmed';

-- Câu 18:
select g.game_name, m.start_time 
from Games g 
left join Matches on g.game_id = m.game_id;

-- Câu 19:
select status, count(*) as total_registrations 
from Registrations 
group by status;

-- Câu 21:
 select *from Matches 
 where entry_fee < (select avg(entry_fee) from Matches);
 
 -- Câu 23:
SELECT * FROM Matches
WHERE YEAR(start_time) = 2025 AND MONTH(start_time) = 11;