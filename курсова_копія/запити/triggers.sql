USE FootballChampionships;
GO

-- 1. Тригер для оновлення голів гравця
CREATE OR ALTER TRIGGER trg_UpdatePlayerGoals
ON MatchEvent
AFTER INSERT, DELETE, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS(SELECT * FROM inserted WHERE EventType = N'Goal')
    BEGIN
        UPDATE p SET p.Goals = p.Goals + 1
        FROM Player p JOIN inserted i ON p.Player_ID = i.Player_ID
        WHERE i.EventType = N'Goal';
    END
    IF EXISTS(SELECT * FROM deleted WHERE EventType = N'Goal')
    BEGIN
        UPDATE p SET p.Goals = p.Goals - 1
        FROM Player p JOIN deleted d ON p.Player_ID = d.Player_ID
        WHERE d.EventType = N'Goal';
    END
END;
GO


USE FootballChampionships;
GO

CREATE OR ALTER TRIGGER trg_UpdateMatchScore
ON MatchEvent
AFTER INSERT, DELETE, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @MatchID INT;
    DECLARE @ChampID INT;
    DECLARE @IsMatchFinished BIT;

    -- Визначаємо ID матчу, де відбулася зміна подій
    SELECT TOP 1 @MatchID = Match_ID 
    FROM (
        SELECT Match_ID FROM inserted
        UNION
        SELECT Match_ID FROM deleted
    ) AS Combined;

    IF @MatchID IS NOT NULL
    BEGIN
        -- Отримуємо Champ_ID та поточний статус завершеності матчу
        SELECT @ChampID = Champ_ID, @IsMatchFinished = IsFinished 
        FROM Match 
        WHERE Match_ID = @MatchID;

        -- 1. ОНОВЛЕННЯ РАХУНКУ В ТАБЛИЦІ MATCH
        -- Це робиться завжди, щоб ви бачили результат, навіть якщо матч ще триває
        UPDATE M
        SET 
            M.HomeScore = ISNULL((
                SELECT COUNT(*) 
                FROM MatchEvent ME 
                JOIN Player P ON ME.Player_ID = P.Player_ID 
                WHERE ME.Match_ID = M.Match_ID 
                  AND ME.EventType = N'Goal' 
                  AND P.Team_ID = M.HomeTeam_ID
            ), 0),
            M.AwayScore = ISNULL((
                SELECT COUNT(*) 
                FROM MatchEvent ME 
                JOIN Player P ON ME.Player_ID = P.Player_ID 
                WHERE ME.Match_ID = M.Match_ID 
                  AND ME.EventType = N'Goal' 
                  AND P.Team_ID = M.AwayTeam_ID
            ), 0)
        FROM Match M
        WHERE M.Match_ID = @MatchID;

        -- 2. ОНОВЛЕННЯ ТУРНІРНОЇ ТАБЛИЦІ (STANDINGS)
        -- Виконується ТІЛЬКИ якщо матч позначений як завершений
        IF @ChampID IS NOT NULL AND @IsMatchFinished = 1
        BEGIN
            -- Тимчасова таблиця для перехоплення виводу процедури (заглушка для Entity Framework)
            DECLARE @SyncTable TABLE (
                Pos INT, Team NVARCHAR(MAX), G INT, W INT, D INT, L INT, 
                GS INT, GA INT, GD INT, Pts INT
            );
            
            INSERT INTO @SyncTable
            EXEC RefreshStandings @ChampID = @ChampID;
        END
    END
END;
GO

CREATE TRIGGER trg_CheckTeamUniqueInRound
ON Match
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Перевіряємо, чи господарі або гості вже грали у цьому турі (Champ_ID + Round)
    IF EXISTS (
        SELECT 1
        FROM Match m
        INNER JOIN inserted i ON m.Champ_ID = i.Champ_ID AND m.Round = i.Round
        WHERE m.Match_ID <> i.Match_ID -- не перевіряємо той самий рядок при оновленні
          AND (
            m.HomeTeam_ID = i.HomeTeam_ID OR 
            m.HomeTeam_ID = i.AwayTeam_ID OR 
            m.AwayTeam_ID = i.HomeTeam_ID OR 
            m.AwayTeam_ID = i.AwayTeam_ID
          )
    )
    BEGIN
        RAISERROR (N'Помилка: Одна з команд вже має призначений матч у цьому турі!', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;

