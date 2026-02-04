USE FootballChampionships

CREATE PROCEDURE GetPlayersByTeamName
    @TeamName NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        p.ShirtNumber AS [№],
        p.Name AS [Ім'я],
        p.Surname AS [Прізвище],
        p.Position AS [Позиція],
        p.Nationality AS [Громадянство],
        t.Name AS [Клуб],
        p.Goals AS [Голи]
    FROM Player p
    JOIN Team t ON p.Team_ID = t.Team_ID
    WHERE t.Name LIKE '%' + @TeamName + '%'
    ORDER BY p.ShirtNumber;
END;
GO

EXEC GetPlayersByTeamName @TeamName = N'Arsenal';


CREATE PROCEDURE GetPlayersByPosition
    @PositionName NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        p.Name AS [Ім'я],
        p.Surname AS [Прізвище],
        t.Name AS [Клуб],
        p.ShirtNumber AS [№],
        p.Nationality AS [Громадянство],
        p.Goals AS [Голи]
    FROM Player p
    JOIN Team t ON p.Team_ID = t.Team_ID
    WHERE p.Position LIKE '%' + @PositionName + '%'
    ORDER BY t.Name, p.Surname;
END;
GO

EXEC GetPlayersByPosition @PositionName = N'Goalkeeper';


CREATE PROCEDURE GetTopScorers
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP 10
        p.Name AS [Ім'я],
        p.Surname AS [Прізвище],
        t.Name AS [Клуб],
        p.Position AS [Позиція],
        p.Goals AS [Забиті м'ячі]
    FROM Player p
    JOIN Team t ON p.Team_ID = t.Team_ID
    WHERE p.Goals > 0  
    ORDER BY p.Goals DESC, p.Surname ASC;
END;
GO

EXEC GetTopScorers;


CREATE PROCEDURE GetTopScorersByChampionship
    @ChampName NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP 10
        p.Name AS [Ім'я],
        p.Surname AS [Прізвище],
        t.Name AS [Клуб],
        c.Name AS [Чемпіонат],
        p.Goals AS [Голи]
    FROM Player p
    JOIN Team t ON p.Team_ID = t.Team_ID
    JOIN Championship c ON t.Champ_ID = c.Champ_ID
    WHERE c.Name LIKE '%' + @ChampName + '%'
      AND p.Goals > 0
    ORDER BY p.Goals DESC, p.Surname ASC;
END;
GO


UPDATE Player SET Goals = 0 WHERE Surname = N'Mudryk';

EXEC GetTopScorersByChampionship @ChampName = N'Premier League';

CREATE PROCEDURE GetPlayersByNationality
    @Nationality NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        p.Name AS [Ім'я],
        p.Surname AS [Прізвище],
        t.Name AS [Клуб],
        p.Position AS [Позиція],
        p.ShirtNumber AS [№],
        p.Goals AS [Голи]
    FROM Player p
    JOIN Team t ON p.Team_ID = t.Team_ID
    WHERE p.Nationality LIKE '%' + @Nationality + '%'
    ORDER BY p.Surname ASC;
END;
GO

EXEC GetPlayersByNationality @Nationality = N'Ukraine';


CREATE PROCEDURE RefreshStandings
    @ChampID INT
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Скидаємо статистику до нуля перед перерахунком
    UPDATE Standing
    SET Played = 0, Wins = 0, Draws = 0, Losses = 0, 
        GoalsFor = 0, GoalsAgainst = 0, Points = 0
    WHERE Champ_ID = @ChampID;

    -- 2. Розрахунок матчів, де команда була Господарем (HomeTeam)
    UPDATE s
    SET 
        s.Played = s.Played + stats.Games,
        s.Wins = s.Wins + stats.W,
        s.Draws = s.Draws + stats.D,
        s.Losses = s.Losses + stats.L,
        s.GoalsFor = s.GoalsFor + stats.GF,
        s.GoalsAgainst = s.GoalsAgainst + stats.GA,
        s.Points = s.Points + (stats.W * 3 + stats.D * 1)
    FROM Standing s
    INNER JOIN (
        SELECT 
            HomeTeam_ID,
            COUNT(*) as Games,
            SUM(CASE WHEN HomeScore > AwayScore THEN 1 ELSE 0 END) as W,
            SUM(CASE WHEN HomeScore = AwayScore THEN 1 ELSE 0 END) as D,
            SUM(CASE WHEN HomeScore < AwayScore THEN 1 ELSE 0 END) as L,
            SUM(HomeScore) as GF,
            SUM(AwayScore) as GA
        FROM Match
        WHERE Champ_ID = @ChampID
        GROUP BY HomeTeam_ID
    ) stats ON s.Team_ID = stats.HomeTeam_ID;

    -- 3. Розрахунок матчів, де команда була Гостем (AwayTeam)
    UPDATE s
    SET 
        s.Played = s.Played + stats.Games,
        s.Wins = s.Wins + stats.W,
        s.Draws = s.Draws + stats.D,
        s.Losses = s.Losses + stats.L,
        s.GoalsFor = s.GoalsFor + stats.GF,
        s.GoalsAgainst = s.GoalsAgainst + stats.GA,
        s.Points = s.Points + (stats.W * 3 + stats.D * 1)
    FROM Standing s
    INNER JOIN (
        SELECT 
            AwayTeam_ID,
            COUNT(*) as Games,
            SUM(CASE WHEN AwayScore > HomeScore THEN 1 ELSE 0 END) as W,
            SUM(CASE WHEN AwayScore = HomeScore THEN 1 ELSE 0 END) as D,
            SUM(CASE WHEN AwayScore < HomeScore THEN 1 ELSE 0 END) as L,
            SUM(AwayScore) as GF,
            SUM(HomeScore) as GA
        FROM Match
        WHERE Champ_ID = @ChampID
        GROUP BY AwayTeam_ID
    ) stats ON s.Team_ID = stats.AwayTeam_ID;

    -- 4. Фінальний вивід відсортованої таблиці
    SELECT 
        ROW_NUMBER() OVER(ORDER BY Points DESC, (GoalsFor - GoalsAgainst) DESC, GoalsFor DESC) AS [Місце],
        t.Name AS [Команда],
        s.Played AS [І], s.Wins AS [В], s.Draws AS [Н], s.Losses AS [П],
        s.GoalsFor AS [ЗМ], s.GoalsAgainst AS [ПМ], 
        (s.GoalsFor - s.GoalsAgainst) AS [РМ], s.Points AS [Очки]
    FROM Standing s
    JOIN Team t ON s.Team_ID = t.Team_ID
    WHERE s.Champ_ID = @ChampID
    ORDER BY [Місце];
END;

-- Додаємо матч: Команда 1 проти Команди 2 (рахунок 3:1)
INSERT INTO Match (Champ_ID, Round, MatchDate, Stadium_ID, Referee_ID, HomeTeam_ID, AwayTeam_ID, HomeScore, AwayScore)
VALUES (1, 1, GETDATE(), 1, 1, 1, 2, 3, 1);

-- Запускаємо процедуру для чемпіонату №1
EXEC RefreshStandings @ChampID = 1;


USE FootballChampionships;
GO

USE FootballChampionships;
GO

CREATE OR ALTER PROCEDURE RefreshStandings
    @ChampID INT
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Видаляємо старі записи для цього чемпіонату
    DELETE FROM Standing WHERE Champ_ID = @ChampID;

    -- Тимчасова таблиця для розрахунків
    DECLARE @FinalStats TABLE (
        Team_ID INT, 
        P INT DEFAULT 0, -- Played
        W INT DEFAULT 0, -- Wins
        D INT DEFAULT 0, -- Draws
        L INT DEFAULT 0, -- Losses
        GF INT DEFAULT 0, -- Goals For
        GA INT DEFAULT 0  -- Goals Against
    );

    -- 2. Розраховуємо статистику тільки для ЗАВЕРШЕНИХ матчів
    INSERT INTO @FinalStats (Team_ID, P, W, D, L, GF, GA)
    SELECT 
        Team_ID, 
        SUM(PlayedCount), SUM(WinCount), SUM(DrawCount), SUM(LossCount), SUM(GoalsFor), SUM(GoalsAgainst)
    FROM (
        -- Статистика як Господарі
        SELECT 
            HomeTeam_ID AS Team_ID,
            COUNT(*) AS PlayedCount,
            SUM(CASE WHEN HomeScore > AwayScore THEN 1 ELSE 0 END) AS WinCount,
            SUM(CASE WHEN HomeScore = AwayScore THEN 1 ELSE 0 END) AS DrawCount,
            SUM(CASE WHEN HomeScore < AwayScore THEN 1 ELSE 0 END) AS LossCount,
            SUM(HomeScore) AS GoalsFor,
            SUM(AwayScore) AS GoalsAgainst
        FROM Match
        WHERE Champ_ID = @ChampID AND IsFinished = 1 -- ВАЖЛИВО!
        GROUP BY HomeTeam_ID

        UNION ALL

        -- Статистика як Гості
        SELECT 
            AwayTeam_ID AS Team_ID,
            COUNT(*) AS PlayedCount,
            SUM(CASE WHEN AwayScore > HomeScore THEN 1 ELSE 0 END) AS WinCount,
            SUM(CASE WHEN AwayScore = HomeScore THEN 1 ELSE 0 END) AS DrawCount,
            SUM(CASE WHEN AwayScore < HomeScore THEN 1 ELSE 0 END) AS LossCount,
            SUM(AwayScore) AS GoalsFor,
            SUM(HomeScore) AS GoalsAgainst
        FROM Match
        WHERE Champ_ID = @ChampID AND IsFinished = 1 -- ВАЖЛИВО!
        GROUP BY AwayTeam_ID
    ) AS Combined
    GROUP BY Team_ID;

    -- 3. Вставляємо дані в Standing
    -- Для команд, які ще не грали (не потрапили в @FinalStats), записи просто не створюватимуться,
    -- або можна додати логіку за замовчуванням.
    INSERT INTO Standing (Champ_ID, Team_ID, Played, Wins, Draws, Losses, GoalsFor, GoalsAgainst, Points)
    SELECT 
        @ChampID,
        Team_ID,
        P, W, D, L, GF, GA,
        (W * 3 + D * 1)
    FROM @FinalStats;

    -- 4. Повертаємо результат для відображення
    SELECT 
        ROW_NUMBER() OVER (ORDER BY S.Points DESC, (S.GoalsFor - S.GoalsAgainst) DESC, S.GoalsFor DESC) AS [Місце],
        T.Name AS [Команда],
        S.Played AS [І],
        S.Wins AS [В],
        S.Draws AS [Н],
        S.Losses AS [П],
        S.GoalsFor AS [ЗМ],
        S.GoalsAgainst AS [ПМ],
        (S.GoalsFor - S.GoalsAgainst) AS [РМ],
        S.Points AS [Очки]
    FROM Standing S
    JOIN Team T ON S.Team_ID = T.Team_ID
    WHERE S.Champ_ID = @ChampID
    ORDER BY [Місце];
END;
GO