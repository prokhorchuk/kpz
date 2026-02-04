-- 1. Таблиця стадіонів
CREATE TABLE Stadium (
    Stadium_ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Capacity INT NOT NULL CHECK (Capacity > 0),
    Address NVARCHAR(255) NULL
);

-- 2. Таблиця чемпіонатів
CREATE TABLE Championship (
    Champ_ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Country NVARCHAR(100) NOT NULL,
    Season NVARCHAR(20) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NULL,
    CONSTRAINT chk_dates CHECK (EndDate >= StartDate)
);

-- 3. Таблиця команд
CREATE TABLE Team (
    Team_ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    City NVARCHAR(100) NOT NULL,
    Champ_ID INT NOT NULL,
    FoundedYear INT NULL CHECK (FoundedYear > 1800 AND FoundedYear <= 2025),
    ShortName NVARCHAR(10) NOT NULL,
    CONSTRAINT FK_Team_Champ FOREIGN KEY (Champ_ID) REFERENCES Championship(Champ_ID)
);

-- 4. Таблиця гравців
CREATE TABLE Player (
    Player_ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Surname NVARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Position NVARCHAR(50) DEFAULT 'Unknown',
    Team_ID INT NOT NULL,
    ShirtNumber INT NULL CHECK (ShirtNumber > 0 AND ShirtNumber < 100),
    Nationality NVARCHAR(100) NULL,
    Goals INT DEFAULT 0 CHECK (Goals >= 0),
    CONSTRAINT FK_Player_Team FOREIGN KEY (Team_ID) REFERENCES Team(Team_ID) ON DELETE CASCADE
);

-- 5. Таблиця суддів
CREATE TABLE Referee (
    Referee_ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Surname NVARCHAR(100) NOT NULL,
    Country NVARCHAR(100) NULL
);

-- 6. Таблиця матчів
CREATE TABLE Match (
    Match_ID INT PRIMARY KEY IDENTITY(1,1),
    Champ_ID INT NOT NULL,
    Round INT NOT NULL CHECK (Round > 0),
    MatchDate DATETIME NOT NULL,
    Stadium_ID INT NOT NULL,
    Referee_ID INT NOT NULL,
    HomeTeam_ID INT NOT NULL,
    AwayTeam_ID INT NOT NULL,
    HomeScore INT DEFAULT 0 CHECK (HomeScore >= 0),
    AwayScore INT DEFAULT 0 CHECK (AwayScore >= 0),
    CONSTRAINT chk_different_teams CHECK (HomeTeam_ID <> AwayTeam_ID),
    CONSTRAINT FK_Match_Champ FOREIGN KEY (Champ_ID) REFERENCES Championship(Champ_ID),
    CONSTRAINT FK_Match_Stadium FOREIGN KEY (Stadium_ID) REFERENCES Stadium(Stadium_ID),
    CONSTRAINT FK_Match_Referee FOREIGN KEY (Referee_ID) REFERENCES Referee(Referee_ID),
    CONSTRAINT FK_Match_HomeTeam FOREIGN KEY (HomeTeam_ID) REFERENCES Team(Team_ID),
    CONSTRAINT FK_Match_AwayTeam FOREIGN KEY (AwayTeam_ID) REFERENCES Team(Team_ID)
);

-- 7. Таблиця подій матчу
CREATE TABLE MatchEvent (
    Event_ID INT PRIMARY KEY IDENTITY(1,1),
    Match_ID INT NOT NULL,
    EventType NVARCHAR(50) NOT NULL, 
    Minute INT NOT NULL CHECK (Minute >= 0 AND Minute <= 130),
    Player_ID INT NOT NULL,
    CONSTRAINT FK_Event_Match FOREIGN KEY (Match_ID) REFERENCES Match(Match_ID) ON DELETE CASCADE,
    CONSTRAINT FK_Event_Player FOREIGN KEY (Player_ID) REFERENCES Player(Player_ID)
);

-- 8. Таблиця турнірного становища (Standing)
CREATE TABLE Standing (
    Standing_ID INT PRIMARY KEY IDENTITY(1,1),
    Champ_ID INT NOT NULL,
    Team_ID INT NOT NULL,
    Played INT DEFAULT 0 CHECK (Played >= 0),
    Wins INT DEFAULT 0 CHECK (Wins >= 0),
    Draws INT DEFAULT 0 CHECK (Draws >= 0),
    Losses INT DEFAULT 0 CHECK (Losses >= 0),
    GoalsFor INT DEFAULT 0 CHECK (GoalsFor >= 0),      
    GoalsAgainst INT DEFAULT 0 CHECK (GoalsAgainst >= 0), 
    GoalDifference AS (GoalsFor - GoalsAgainst),       
    Points INT DEFAULT 0 CHECK (Points >= 0),
    
    CONSTRAINT chk_games_sum CHECK (Played = Wins + Draws + Losses),
    
    CONSTRAINT FK_Standing_Champ FOREIGN KEY (Champ_ID) REFERENCES Championship(Champ_ID),
    CONSTRAINT FK_Standing_Team FOREIGN KEY (Team_ID) REFERENCES Team(Team_ID) ON DELETE CASCADE,
    
    CONSTRAINT UQ_Champ_Team UNIQUE (Champ_ID, Team_ID)
);

ALTER TABLE [Match] 
ADD IsFinished BIT NOT NULL DEFAULT 0;
GO

CREATE TABLE [User] (
    User_ID INT PRIMARY KEY IDENTITY(1,1),
    Login NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL, -- В реальному проекті тут має бути хеш
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Role NVARCHAR(20) NOT NULL DEFAULT 'User' -- 'Admin' або 'User'
);

INSERT INTO [User] (Login, Password, Email, Role) 
VALUES ('admin', 'admin123', 'admin@football.com', 'Admin');

ALTER TABLE [User] 
ALTER COLUMN [Password] NVARCHAR(255) NOT NULL;

-- Видалити всіх користувачів, щоб почати "з чистого аркуша"
DELETE FROM [User];

INSERT INTO [User] (Login, Password, Email, Role) 
VALUES (
    'admin', 
    '240be518fab243c5954553736111ac09616e2976451000632d43343c94d3e5e4', 
    'admin@football.com', 
    'Admin'
);

SELECT Login, Password, LEN(Password) as HashLength FROM [User] WHERE Login = 'admin';
UPDATE [User] SET Role = 'Admin' WHERE Login = 'admin';