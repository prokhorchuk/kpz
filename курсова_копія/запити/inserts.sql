use FootballChampionships
INSERT INTO Championship (Name, Country, Season, StartDate, EndDate)
VALUES 
(N'Premier League', N'England', N'2025/26', '2025-08-15', '2026-05-24'),
(N'La Liga', N'Spain', N'2025/26', '2025-08-15', '2026-05-24'),
(N'Serie A', N'Italy', N'2025/26', '2025-08-16', '2026-05-24'),
(N'Bundesliga', N'Germany', N'2025/26', '2025-08-22', '2026-05-16'),
(N'Ligue 1', N'France', N'2025/26', '2025-08-15', '2026-05-17'),
(N'Українська Прем''єр-ліга', N'Україна', N'2025/26', '2025-07-26', '2026-05-30'),
(N'Primeira Liga', N'Portugal', N'2025/26', '2025-08-08', '2026-05-17'),
(N'Eredivisie', N'Netherlands', N'2025/26', '2025-08-08', '2026-05-24');


INSERT INTO Standing (Champ_ID, Team_ID, Played, Wins, Draws, Losses, GoalsFor, GoalsAgainst, Points)
SELECT t.Champ_ID, t.Team_ID, 0, 0, 0, 0, 0, 0, 0
FROM Team t
LEFT JOIN Standing s ON t.Team_ID = s.Team_ID AND t.Champ_ID = s.Champ_ID
WHERE s.Standing_ID IS NULL;


-- Переконайтеся, що Champ_ID = 1 (Premier League)
INSERT INTO Team (Name, City, Champ_ID, FoundedYear, ShortName)
VALUES 
(N'Arsenal', N'London', 1, 1886, N'ARS'),
(N'Manchester City', N'Manchester', 1, 1880, N'MCI'),
(N'Aston Villa', N'Birmingham', 1, 1874, N'AVL'),
(N'Liverpool', N'Liverpool', 1, 1892, N'LIV'),
(N'Chelsea', N'London', 1, 1905, N'CHE'),
(N'Manchester United', N'Manchester', 1, 1878, N'MUN'),
(N'Tottenham Hotspur', N'London', 1, 1882, N'TOT'),
(N'Newcastle United', N'Newcastle', 1, 1892, N'NEW'),
(N'Brighton & Hove Albion', N'Brighton', 1, 1901, N'BHA'),
(N'West Ham United', N'London', 1, 1895, N'WHU'),
(N'Crystal Palace', N'London', 1, 1905, N'CRY'),
(N'Wolverhampton Wanderers', N'Wolverhampton', 1, 1877, N'WOL'),
(N'Bournemouth', N'Bournemouth', 1, 1899, N'BOU'),
(N'Brentford', N'London', 1, 1889, N'BRE'),
(N'Fulham', N'London', 1, 1879, N'FUL'),
(N'Nottingham Forest', N'Nottingham', 1, 1865, N'NFO'),
(N'Everton', N'Liverpool', 1, 1878, N'EVE'),
(N'Leeds United', N'Leeds', 1, 1919, N'LEE'),
(N'Burnley', N'Burnley', 1, 1882, N'BUR'),
(N'Sunderland', N'Sunderland', 1, 1879, N'SUN');


INSERT INTO Stadium (Name, City, Capacity, Address)
VALUES 
(N'Emirates Stadium', N'London', 60704, N'Hornsey Rd, London N7 7AJ'),
(N'Etihad Stadium', N'Manchester', 53400, N'Ashton New Rd, Manchester M11 3FF'),
(N'Villa Park', N'Birmingham', 42657, N'Trinity Rd, Birmingham B6 6HE'),
(N'Anfield', N'Liverpool', 61276, N'Anfield Rd, Liverpool L4 0TH'),
(N'Stamford Bridge', N'London', 40343, N'Fulham Rd, London SW6 1HS'),
(N'Old Trafford', N'Manchester', 74310, N'Sir Matt Busby Way, Manchester M16 0RA'),
(N'Tottenham Hotspur Stadium', N'London', 62850, N'782 High Rd, London N17 0BX'),
(N'St James'' Park', N'Newcastle', 52305, N'St. James'' Park, Newcastle NE1 4ST'),
(N'Amex Stadium', N'Brighton', 31876, N'Village Way, Brighton BN1 9BL'),
(N'London Stadium', N'London', 62500, N'Queen Elizabeth Olympic Park, London E20 2ST'),
(N'Selhurst Park', N'London', 25486, N'Holmesdale Rd, London SE25 6PU'),
(N'Molineux Stadium', N'Wolverhampton', 32050, N'Waterloo Rd, Wolverhampton WV1 4QR'),
(N'Vitality Stadium', N'Bournemouth', 11307, N'Kings Park, Bournemouth BH7 7AF'),
(N'Gtech Community Stadium', N'London', 17250, N'Lionel Rd S, Brentford TW8 0RU'),
(N'Craven Cottage', N'London', 22384, N'Stevenage Rd, London SW6 6HH'),
(N'City Ground', N'Nottingham', 30445, N'Pavilion Rd, West Bridgford, Nottingham NG2 5GJ'),
(N'Everton Stadium', N'Liverpool', 52888, N'Bramley-Moore Dock, Liverpool'), -- Новий стадіон Евертона
(N'Elland Road', N'Leeds', 37890, N'Elland Rd, Beeston, Leeds LS11 0ES'),
(N'Turf Moor', N'Burnley', 21944, N'Harry Potts Way, Burnley BB10 4BX'),
(N'Stadium of Light', N'Sunderland', 49000, N'Sunderland SR5 1SU');

INSERT INTO Stadium (Name, City, Capacity, Address)
VALUES 
(N'Emirates Stadium', N'London', 60704, N'Hornsey Rd, London N7 7AJ'),
(N'Etihad Stadium', N'Manchester', 53400, N'Ashton New Rd, Manchester M11 3FF'),
(N'Villa Park', N'Birmingham', 42657, N'Trinity Rd, Birmingham B6 6HE'),
(N'Anfield', N'Liverpool', 61276, N'Anfield Rd, Liverpool L4 0TH'),
(N'Stamford Bridge', N'London', 40343, N'Fulham Rd, London SW6 1HS'),
(N'Old Trafford', N'Manchester', 74310, N'Sir Matt Busby Way, Manchester M16 0RA'),
(N'Tottenham Hotspur Stadium', N'London', 62850, N'782 High Rd, London N17 0BX'),
(N'St James'' Park', N'Newcastle', 52305, N'St. James'' Park, Newcastle NE1 4ST'),
(N'Amex Stadium', N'Brighton', 31876, N'Village Way, Brighton BN1 9BL'),
(N'London Stadium', N'London', 62500, N'Queen Elizabeth Olympic Park, London E20 2ST'),
(N'Selhurst Park', N'London', 25486, N'Holmesdale Rd, London SE25 6PU'),
(N'Molineux Stadium', N'Wolverhampton', 32050, N'Waterloo Rd, Wolverhampton WV1 4QR'),
(N'Vitality Stadium', N'Bournemouth', 11307, N'Kings Park, Bournemouth BH7 7AF'),
(N'Gtech Community Stadium', N'London', 17250, N'Lionel Rd S, Brentford TW8 0RU'),
(N'Craven Cottage', N'London', 22384, N'Stevenage Rd, London SW6 6HH'),
(N'City Ground', N'Nottingham', 30445, N'Pavilion Rd, West Bridgford, Nottingham NG2 5GJ'),
(N'Everton Stadium', N'Liverpool', 52888, N'Bramley-Moore Dock, Liverpool'), 
(N'Elland Road', N'Leeds', 37890, N'Elland Rd, Beeston, Leeds LS11 0ES'),
(N'Turf Moor', N'Burnley', 21944, N'Harry Potts Way, Burnley BB10 4BX'),
(N'Stadium of Light', N'Sunderland', 49000, N'Sunderland SR5 1SU');

-- Переконайтеся, що Team_ID = 1 відповідає Арсеналу
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'David', N'Raya', '1995-09-15', N'Goalkeeper', 1, 22, N'Spain', 0),
(N'Neto', N'Murara', '1989-07-19', N'Goalkeeper', 1, 32, N'Brazil', 0),
(N'William', N'Saliba', '2001-03-24', N'Defender', 1, 2, N'France', 0),
(N'Gabriel', N'Magalh?es', '1997-12-19', N'Defender', 1, 6, N'Brazil', 0),
(N'Ben', N'White', '1997-10-08', N'Defender', 1, 4, N'England', 0),
(N'Jurrien', N'Timber', '2001-06-17', N'Defender', 1, 12, N'Netherlands', 0),
(N'Riccardo', N'Calafiori', '2002-05-19', N'Defender', 1, 33, N'Italy', 0),
(N'Oleksandr', N'Zinchenko', '1996-12-15', N'Defender', 1, 17, N'Ukraine', 0),
(N'Thomas', N'Partey', '1993-06-13', N'Midfielder', 1, 5, N'Ghana', 0),
(N'Declan', N'Rice', '1999-01-14', N'Midfielder', 1, 41, N'England', 0),
(N'Martin', N'?degaard', '1998-12-17', N'Midfielder', 1, 8, N'Norway', 0),
(N'Mikel', N'Merino', '1996-06-22', N'Midfielder', 1, 23, N'Spain', 0),
(N'Jorginho', N'Frello', '1991-12-20', N'Midfielder', 1, 20, N'Italy', 0),
(N'Kai', N'Havertz', '1999-06-11', N'Forward', 1, 29, N'Germany', 0),
(N'Bukayo', N'Saka', '2001-09-05', N'Forward', 1, 7, N'England', 0),
(N'Gabriel', N'Martinelli', '2001-06-18', N'Forward', 1, 11, N'Brazil', 0),
(N'Leandro', N'Trossard', '1994-12-04', N'Forward', 1, 19, N'Belgium', 0),
(N'Gabriel', N'Jesus', '1997-04-03', N'Forward', 1, 9, N'Brazil', 0),
(N'Raheem', N'Sterling', '1994-12-08', N'Forward', 1, 30, N'England', 0),
(N'Ethan', N'Nwaneri', '2007-03-21', N'Midfielder', 1, 53, N'England', 0);


-- Переконайтеся, що Team_ID = 2 відповідає Manchester City
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Ederson', N'Moraes', '1993-08-17', N'Goalkeeper', 2, 31, N'Brazil', 0),
(N'Stefan', N'Ortega', '1992-11-06', N'Goalkeeper', 2, 18, N'Germany', 0),
(N'Kyle', N'Walker', '1990-05-28', N'Defender', 2, 2, N'England', 0),
(N'R?ben', N'Dias', '1997-05-14', N'Defender', 2, 3, N'Portugal', 0),
(N'John', N'Stones', '1994-05-28', N'Defender', 2, 5, N'England', 0),
(N'Nathan', N'Ak?', '1995-02-18', N'Defender', 2, 6, N'Netherlands', 0),
(N'Josko', N'Gvardiol', '2002-01-23', N'Defender', 2, 24, N'Croatia', 0),
(N'Manuel', N'Akanji', '1995-07-19', N'Defender', 2, 25, N'Switzerland', 0),
(N'Rico', N'Lewis', '2004-11-21', N'Defender', 2, 82, N'England', 0),
(N'Rodri', N'Hern?ndez', '1996-06-22', N'Midfielder', 2, 16, N'Spain', 0),
(N'Mateo', N'Kovacic', '1994-05-06', N'Midfielder', 2, 8, N'Croatia', 0),
(N'Kevin', N'De Bruyne', '1991-06-28', N'Midfielder', 2, 17, N'Belgium', 0),
(N'Bernardo', N'Silva', '1994-08-10', N'Midfielder', 2, 20, N'Portugal', 0),
(N'Phil', N'Foden', '2000-05-28', N'Midfielder', 2, 47, N'England', 0),
(N'Ilkay', N'G?ndogan', '1990-10-24', N'Midfielder', 2, 19, N'Germany', 0),
(N'Matheus', N'Nunes', '1998-08-27', N'Midfielder', 2, 27, N'Portugal', 0),
(N'Erling', N'Haaland', '2000-07-21', N'Forward', 2, 9, N'Norway', 0),
(N'Jeremy', N'Doku', '2002-05-27', N'Forward', 2, 11, N'Belgium', 0),
(N'Jack', N'Grealish', '1995-09-10', N'Forward', 2, 10, N'England', 0),
(N'Savinho', N'Moreira', '2004-04-10', N'Forward', 2, 26, N'Brazil', 0);

-- Переконайтеся, що Team_ID = 3 відповідає Aston Villa
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Emiliano', N'Mart?nez', '1992-09-02', N'Goalkeeper', 3, 23, N'Argentina', 0),
(N'Robin', N'Olsen', '1990-01-08', N'Goalkeeper', 3, 25, N'Sweden', 0),
(N'Ezri', N'Konsa', '1997-10-23', N'Defender', 3, 4, N'England', 0),
(N'Pau', N'Torres', '1997-01-16', N'Defender', 3, 14, N'Spain', 0),
(N'Diego', N'Carlos', '1993-03-15', N'Defender', 3, 3, N'Brazil', 0),
(N'Tyrone', N'Mings', '1993-03-13', N'Defender', 3, 5, N'England', 0),
(N'Lucas', N'Digne', '1993-07-20', N'Defender', 3, 12, N'France', 0),
(N'Matty', N'Cash', '1997-08-07', N'Defender', 3, 2, N'Poland', 0),
(N'Ian', N'Maatsen', '2002-03-10', N'Defender', 3, 22, N'Netherlands', 0),
(N'Boubacar', N'Kamara', '1999-11-23', N'Midfielder', 3, 44, N'France', 0),
(N'Youri', N'Tielemans', '1997-05-07', N'Midfielder', 3, 8, N'Belgium', 0),
(N'John', N'McGinn', '1994-10-18', N'Midfielder', 3, 7, N'Scotland', 0),
(N'Amadou', N'Onana', '2001-08-16', N'Midfielder', 3, 24, N'Belgium', 0),
(N'Ross', N'Barkley', '1993-12-05', N'Midfielder', 3, 18, N'England', 0),
(N'Jacob', N'Ramsey', '2001-05-28', N'Midfielder', 3, 41, N'England', 0),
(N'Morgan', N'Rogers', '2002-07-26', N'Forward', 3, 27, N'England', 0),
(N'Leon', N'Bailey', '1997-08-09', N'Forward', 3, 31, N'Jamaica', 0),
(N'Ollie', N'Watkins', '1995-12-30', N'Forward', 3, 11, N'England', 0),
(N'Jhon', N'Dur?n', '2003-12-13', N'Forward', 3, 9, N'Colombia', 0),
(N'Emiliano', N'Buend?a', '1996-12-25', N'Forward', 3, 10, N'Argentina', 0);

-- Переконайтеся, що Team_ID = 4 відповідає Liverpool
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Alisson', N'Becker', '1992-10-02', N'Goalkeeper', 4, 1, N'Brazil', 0),
(N'Caoimhin', N'Kelleher', '1998-11-23', N'Goalkeeper', 4, 62, N'Ireland', 0),
(N'Virgil', N'van Dijk', '1991-07-08', N'Defender', 4, 4, N'Netherlands', 0),
(N'Ibrahima', N'Konat?', '1999-05-25', N'Defender', 4, 5, N'France', 0),
(N'Trent', N'Alexander-Arnold', '1998-10-07', N'Defender', 4, 66, N'England', 0),
(N'Andrew', N'Robertson', '1994-03-11', N'Defender', 4, 26, N'Scotland', 0),
(N'Kostas', N'Tsimikas', '1996-05-12', N'Defender', 4, 21, N'Greece', 0),
(N'Joe', N'Gomez', '1997-05-23', N'Defender', 4, 2, N'England', 0),
(N'Jarell', N'Quansah', '2003-01-29', N'Defender', 4, 78, N'England', 0),
(N'Conor', N'Bradley', '2003-07-09', N'Defender', 4, 84, N'Northern Ireland', 0),
(N'Alexis', N'Mac Allister', '1998-12-24', N'Midfielder', 4, 10, N'Argentina', 0),
(N'Dominik', N'Szoboszlai', '2000-10-25', N'Midfielder', 4, 8, N'Hungary', 0),
(N'Ryan', N'Gravenberch', '2002-05-16', N'Midfielder', 4, 38, N'Netherlands', 0),
(N'Curtis', N'Jones', '2001-01-30', N'Midfielder', 4, 17, N'England', 0),
(N'Harvey', N'Elliott', '2003-04-04', N'Midfielder', 4, 19, N'England', 0),
(N'Wataru', N'Endo', '1993-02-09', N'Midfielder', 4, 3, N'Japan', 0),
(N'Mohamed', N'Salah', '1992-06-15', N'Forward', 4, 11, N'Egypt', 0),
(N'Luis', N'D?az', '1997-01-13', N'Forward', 4, 7, N'Colombia', 0),
(N'Darwin', N'N??ez', '1999-06-24', N'Forward', 4, 9, N'Uruguay', 0),
(N'Cody', N'Gakpo', '1999-05-07', N'Forward', 4, 18, N'Netherlands', 0);

-- Переконайтеся, що Team_ID = 5 відповідає Chelsea
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Robert', N'S?nchez', '1997-11-18', N'Goalkeeper', 5, 1, N'Spain', 0),
(N'Filip', N'J?rgensen', '2002-04-16', N'Goalkeeper', 5, 12, N'Denmark', 0),
(N'Reece', N'James', '1999-12-08', N'Defender', 5, 24, N'England', 0),
(N'Levi', N'Colwill', '2003-02-26', N'Defender', 5, 6, N'England', 0),
(N'Wesley', N'Fofana', '2000-12-17', N'Defender', 5, 29, N'France', 0),
(N'Marc', N'Cucurella', '1998-07-22', N'Defender', 5, 3, N'Spain', 0),
(N'Malo', N'Gusto', '2003-05-19', N'Defender', 5, 27, N'France', 0),
(N'Axel', N'Disasi', '1998-03-11', N'Defender', 5, 2, N'France', 0),
(N'Beno?t', N'Badiashile', '2001-03-26', N'Defender', 5, 5, N'France', 0),
(N'Tosin', N'Adarabioyo', '1997-10-05', N'Defender', 5, 4, N'England', 0),
(N'Enzo', N'Fern?ndez', '2001-01-17', N'Midfielder', 5, 8, N'Argentina', 0),
(N'Mois?s', N'Caicedo', '2001-11-02', N'Midfielder', 5, 25, N'Ecuador', 0),
(N'Cole', N'Palmer', '2002-05-06', N'Midfielder', 5, 20, N'England', 0),
(N'Rom?o', N'Lavia', '2004-01-06', N'Midfielder', 5, 45, N'Belgium', 0),
(N'Christopher', N'Nkunku', '1997-11-14', N'Forward', 5, 18, N'France', 0),
(N'Nicolas', N'Jackson', '2001-06-20', N'Forward', 5, 15, N'Senegal', 0),
(N'Mykhailo', N'Mudryk', '2001-01-05', N'Forward', 5, 10, N'Ukraine', 0),
(N'Noni', N'Madueke', '2002-03-10', N'Forward', 5, 11, N'England', 0),
(N'Pedro', N'Neto', '2000-03-09', N'Forward', 5, 7, N'Portugal', 0),
(N'Jo?o', N'F?lix', '1999-11-10', N'Forward', 5, 14, N'Portugal', 0);

-- Переконайтеся, що Team_ID = 6 відповідає Manchester United
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Andr?', N'Onana', '1996-04-02', N'Goalkeeper', 6, 24, N'Cameroon', 0),
(N'Altay', N'Bayindir', '1998-04-14', N'Goalkeeper', 6, 1, N'Turkey', 0),
(N'Matthijs', N'de Ligt', '1999-08-12', N'Defender', 6, 4, N'Netherlands', 0),
(N'Lisandro', N'Mart?nez', '1998-01-18', N'Defender', 6, 6, N'Argentina', 0),
(N'Leny', N'Yoro', '2005-11-13', N'Defender', 6, 15, N'France', 0),
(N'Harry', N'Maguire', '1993-03-05', N'Defender', 6, 5, N'England', 0),
(N'Diogo', N'Dalot', '1999-03-18', N'Defender', 6, 20, N'Portugal', 0),
(N'Noussair', N'Mazraoui', '1997-11-14', N'Defender', 6, 3, N'Morocco', 0),
(N'Luke', N'Shaw', '1995-07-12', N'Defender', 6, 23, N'England', 0),
(N'Tyrell', N'Malacia', '1999-08-17', N'Defender', 6, 12, N'Netherlands', 0),
(N'Kobbie', N'Mainoo', '2005-04-19', N'Midfielder', 6, 37, N'England', 0),
(N'Bruno', N'Fernandes', '1994-09-08', N'Midfielder', 6, 8, N'Portugal', 0),
(N'Manuel', N'Ugarte', '2001-04-11', N'Midfielder', 6, 25, N'Uruguay', 0),
(N'Casemiro', N'Casimiro', '1992-02-23', N'Midfielder', 6, 18, N'Brazil', 0),
(N'Mason', N'Mount', '1999-01-10', N'Midfielder', 6, 7, N'England', 0),
(N'Christian', N'Eriksen', '1992-02-14', N'Midfielder', 6, 14, N'Denmark', 0),
(N'Marcus', N'Rashford', '1997-10-31', N'Forward', 6, 10, N'England', 0),
(N'Rasmus', N'H?jlund', '2003-02-04', N'Forward', 6, 9, N'Denmark', 0),
(N'Alejandro', N'Garnacho', '2004-07-01', N'Forward', 6, 17, N'Argentina', 0),
(N'Joshua', N'Zirkzee', '2001-05-22', N'Forward', 6, 11, N'Netherlands', 0);

-- Переконайтеся, що Team_ID = 7 відповідає Tottenham Hotspur
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Guglielmo', N'Vicario', '1996-10-07', N'Goalkeeper', 7, 1, N'Italy', 0),
(N'Fraser', N'Forster', '1988-03-17', N'Goalkeeper', 7, 20, N'England', 0),
(N'Cristian', N'Romero', '1998-04-27', N'Defender', 7, 17, N'Argentina', 0),
(N'Micky', N'van de Ven', '2001-04-19', N'Defender', 7, 37, N'Netherlands', 0),
(N'Radu', N'Dragusin', '2002-02-03', N'Defender', 7, 6, N'Romania', 0),
(N'Pedro', N'Porro', '1999-09-13', N'Defender', 7, 23, N'Spain', 0),
(N'Destiny', N'Udogie', '2002-11-28', N'Defender', 7, 13, N'Italy', 0),
(N'Archie', N'Gray', '2006-03-12', N'Defender', 7, 14, N'England', 0),
(N'Djed', N'Spence', '2000-08-09', N'Defender', 7, 24, N'England', 0),
(N'Yves', N'Bissouma', '1996-08-30', N'Midfielder', 7, 8, N'Mali', 0),
(N'Pape', N'Matar Sarr', '2002-09-14', N'Midfielder', 7, 29, N'Senegal', 0),
(N'James', N'Maddison', '1996-11-23', N'Midfielder', 7, 10, N'England', 0),
(N'Rodrigo', N'Bentancur', '1997-06-25', N'Midfielder', 7, 30, N'Uruguay', 0),
(N'Dejan', N'Kulusevski', '2000-04-25', N'Forward', 7, 21, N'Sweden', 0),
(N'Lucas', N'Bergvall', '2006-02-02', N'Midfielder', 7, 15, N'Sweden', 0),
(N'Brennan', N'Johnson', '2001-05-23', N'Forward', 7, 22, N'Wales', 0),
(N'Heung-min', N'Son', '1992-07-08', N'Forward', 7, 7, N'South Korea', 0),
(N'Dominic', N'Solanke', '1997-09-14', N'Forward', 7, 19, N'England', 0),
(N'Richarlison', N'Andrade', '1997-05-10', N'Forward', 7, 9, N'Brazil', 0),
(N'Wilson', N'Odobert', '2004-11-28', N'Forward', 7, 28, N'France', 0);

-- Переконайтеся, що Team_ID = 8 відповідає Newcastle United
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Nick', N'Pope', '1992-04-19', N'Goalkeeper', 8, 22, N'England', 0),
(N'Odysseas', N'Vlachodimos', '1994-04-26', N'Goalkeeper', 8, 19, N'Greece', 0),
(N'Sven', N'Botman', '2000-01-12', N'Defender', 8, 4, N'Netherlands', 0),
(N'Fabian', N'Sch?r', '1991-12-20', N'Defender', 8, 5, N'Switzerland', 0),
(N'Dan', N'Burn', '1992-05-04', N'Defender', 8, 33, N'England', 0),
(N'Tino', N'Livramento', '2002-11-12', N'Defender', 8, 21, N'England', 0),
(N'Lewis', N'Hall', '2004-09-08', N'Defender', 8, 20, N'England', 0),
(N'Kieran', N'Trippier', '1990-09-19', N'Defender', 8, 2, N'England', 0),
(N'Lloyd', N'Kelly', '1998-10-06', N'Defender', 8, 25, N'England', 0),
(N'Bruno', N'Guimar?es', '1997-11-16', N'Midfielder', 8, 39, N'Brazil', 0),
(N'Sandro', N'Tonali', '2000-05-08', N'Midfielder', 8, 8, N'Italy', 0),
(N'Joelinton', N'Cassio', '1996-08-14', N'Midfielder', 8, 7, N'Brazil', 0),
(N'Sean', N'Longstaff', '1997-10-30', N'Midfielder', 8, 36, N'England', 0),
(N'Joe', N'Willock', '1999-08-20', N'Midfielder', 8, 28, N'England', 0),
(N'Alexander', N'Isak', '1999-09-21', N'Forward', 8, 14, N'Sweden', 0),
(N'Anthony', N'Gordon', '2001-02-24', N'Forward', 8, 10, N'England', 0),
(N'Harvey', N'Barnes', '1997-12-09', N'Forward', 8, 11, N'England', 0),
(N'Callum', N'Wilson', '1992-02-27', N'Forward', 8, 9, N'England', 0),
(N'Jacob', N'Murphy', '1995-02-24', N'Forward', 8, 23, N'England', 0),
(N'Miguel', N'Almir?n', '1994-02-10', N'Forward', 8, 24, N'Paraguay', 0);

-- Переконайтеся, що Team_ID = 9 відповідає Brighton & Hove Albion
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Bart', N'Verbruggen', '2002-08-18', N'Goalkeeper', 9, 1, N'Netherlands', 0),
(N'Jason', N'Steele', '1990-08-18', N'Goalkeeper', 9, 23, N'England', 0),
(N'Lewis', N'Dunk', '1991-11-21', N'Defender', 9, 5, N'England', 0),
(N'Jan Paul', N'van Hecke', '2000-06-08', N'Defender', 9, 29, N'Netherlands', 0),
(N'Igor', N'Julio', '1998-02-07', N'Defender', 9, 3, N'Brazil', 0),
(N'Pervis', N'Estupi??n', '1998-01-21', N'Defender', 9, 30, N'Ecuador', 0),
(N'Jo?l', N'Veltman', '1992-01-15', N'Defender', 9, 34, N'Netherlands', 0),
(N'Ferdi', N'Kad?o?lu', '1999-10-07', N'Defender', 9, 24, N'Turkey', 0),
(N'Tariq', N'Lamptey', '2000-09-30', N'Defender', 9, 2, N'Ghana', 0),
(N'Carlos', N'Baleba', '2004-01-03', N'Midfielder', 9, 20, N'Cameroon', 0),
(N'Mats', N'Wieffer', '1999-11-16', N'Midfielder', 9, 27, N'Netherlands', 0),
(N'Jack', N'Hinshelwood', '2005-04-11', N'Midfielder', 9, 41, N'England', 0),
(N'Matt', N'O''Riley', '2000-11-21', N'Midfielder', 9, 33, N'Denmark', 0),
(N'Yasin', N'Ayari', '2003-10-06', N'Midfielder', 9, 26, N'Sweden', 0),
(N'Kaoru', N'Mitoma', '1997-05-20', N'Forward', 9, 22, N'Japan', 0),
(N'Yankuba', N'Minteh', '2004-07-22', N'Forward', 9, 17, N'Gambia', 0),
(N'Simon', N'Adingra', '2002-01-01', N'Forward', 9, 10, N'Ivory Coast', 0),
(N'Jo?o', N'Pedro', '2001-09-26', N'Forward', 9, 9, N'Brazil', 0),
(N'Evan', N'Ferguson', '2004-10-19', N'Forward', 9, 28, N'Ireland', 0),
(N'Danny', N'Welbeck', '1990-11-26', N'Forward', 9, 18, N'England', 0);

-- Переконайтеся, що Team_ID = 10 відповідає West Ham United
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Alphonse', N'Areola', '1993-02-27', N'Goalkeeper', 10, 23, N'France', 0),
(N'?ukasz', N'Fabia?ski', '1985-04-18', N'Goalkeeper', 10, 1, N'Poland', 0),
(N'Max', N'Kilman', '1997-05-23', N'Defender', 10, 26, N'England', 0),
(N'Jean-Clair', N'Todibo', '1999-12-30', N'Defender', 10, 25, N'France', 0),
(N'Konstantinos', N'Mavropanos', '1997-12-11', N'Defender', 10, 15, N'Greece', 0),
(N'Emerson', N'Palmieri', '1994-08-03', N'Defender', 10, 33, N'Italy', 0),
(N'Aaron', N'Wan-Bissaka', '1997-11-26', N'Defender', 10, 29, N'England', 0),
(N'Vladimir', N'Coufal', '1992-08-22', N'Defender', 10, 5, N'Czech Republic', 0),
(N'Guido', N'Rodr?guez', '1994-04-12', N'Midfielder', 10, 24, N'Argentina', 0),
(N'Edson', N'?lvarez', '1997-10-24', N'Midfielder', 10, 19, N'Mexico', 0),
(N'Tom??', N'Sou?ek', '1995-02-27', N'Midfielder', 10, 28, N'Czech Republic', 0),
(N'Lucas', N'Paquet?', '1997-08-27', N'Midfielder', 10, 10, N'Brazil', 0),
(N'Carlos', N'Soler', '1997-01-02', N'Midfielder', 10, 4, N'Spain', 0),
(N'Mohammed', N'Kudus', '2000-08-02', N'Forward', 10, 14, N'Ghana', 0),
(N'Jarrod', N'Bowen', '1996-12-20', N'Forward', 10, 20, N'England', 0),
(N'Crysencio', N'Summerville', '2001-10-30', N'Forward', 10, 7, N'Netherlands', 0),
(N'Michail', N'Antonio', '1990-03-28', N'Forward', 10, 9, N'Jamaica', 0),
(N'Niclas', N'F?llkrug', '1993-02-09', N'Forward', 10, 11, N'Germany', 0),
(N'Danny', N'Ings', '1992-07-23', N'Forward', 10, 18, N'England', 0),
(N'Luis', N'Guilherme', '2006-02-09', N'Forward', 10, 17, N'Brazil', 0);

-- Переконайтеся, що Team_ID = 11 відповідає Crystal Palace
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Dean', N'Henderson', '1997-03-12', N'Goalkeeper', 11, 1, N'England', 0),
(N'Matt', N'Turner', '1994-06-24', N'Goalkeeper', 11, 30, N'USA', 0),
(N'Marc', N'Gu?hi', '2000-07-13', N'Defender', 11, 6, N'England', 0),
(N'Maxence', N'Lacroix', '2000-04-06', N'Defender', 11, 5, N'France', 0),
(N'Trevor', N'Chalobah', '1999-07-05', N'Defender', 11, 27, N'England', 0),
(N'Chris', N'Richards', '2000-03-28', N'Defender', 11, 26, N'USA', 0),
(N'Tyrick', N'Mitchell', '1999-09-01', N'Defender', 11, 3, N'England', 0),
(N'Daniel', N'Mu?oz', '1996-05-26', N'Defender', 11, 12, N'Colombia', 0),
(N'Chadi', N'Riad', '2003-07-17', N'Defender', 11, 4, N'Morocco', 0),
(N'Adam', N'Wharton', '2004-02-06', N'Midfielder', 11, 20, N'England', 0),
(N'Cheick', N'Doucour?', '2000-01-08', N'Midfielder', 11, 28, N'Mali', 0),
(N'Jefferson', N'Lerma', '1994-10-25', N'Midfielder', 11, 8, N'Colombia', 0),
(N'Will', N'Hughes', '1995-04-17', N'Midfielder', 11, 19, N'England', 0),
(N'Daichi', N'Kamada', '1996-08-05', N'Midfielder', 11, 18, N'Japan', 0),
(N'Eberechi', N'Eze', '1998-06-29', N'Forward', 11, 10, N'England', 0),
(N'Jean-Philippe', N'Mateta', '1997-06-28', N'Forward', 11, 14, N'France', 0),
(N'Isma?la', N'Sarr', '1998-02-25', N'Forward', 11, 23, N'Senegal', 0),
(N'Eddie', N'Nketiah', '1999-05-30', N'Forward', 11, 9, N'England', 0),
(N'Matheus', N'Fran?a', '2004-04-01', N'Forward', 11, 11, N'Brazil', 0),
(N'Rob', N'Holding', '1995-09-20', N'Defender', 11, 4, N'England', 0);

-- Переконайтеся, що Team_ID = 12 відповідає Wolverhampton Wanderers
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Jos?', N'S?', '1993-01-17', N'Goalkeeper', 12, 1, N'Portugal', 0),
(N'Sam', N'Johnstone', '1993-03-25', N'Goalkeeper', 12, 31, N'England', 0),
(N'Max', N'Kilman', '1997-05-23', N'Defender', 12, 23, N'England', 0),
(N'Craig', N'Dawson', '1990-05-06', N'Defender', 12, 15, N'England', 0),
(N'Toti', N'Gomes', '1999-01-16', N'Defender', 12, 24, N'Portugal', 0),
(N'Santiago', N'Bueno', '1998-11-09', N'Defender', 12, 4, N'Uruguay', 0),
(N'Rayan', N'A?t-Nouri', '2001-06-06', N'Defender', 12, 3, N'Algeria', 0),
(N'N?lson', N'Semedo', '1993-11-16', N'Defender', 12, 22, N'Portugal', 0),
(N'Matt', N'Doherty', '1992-01-16', N'Defender', 12, 2, N'Ireland', 0),
(N'Mario', N'Lemina', '1993-09-01', N'Midfielder', 12, 5, N'Gabon', 0),
(N'Jo?o', N'Gomes', '2001-02-12', N'Midfielder', 12, 8, N'Brazil', 0),
(N'Andr?', N'Trindade', '2001-07-16', N'Midfielder', 12, 7, N'Brazil', 0),
(N'Tommy', N'Doyle', '2001-10-17', N'Midfielder', 12, 20, N'England', 0),
(N'Jean-Ricner', N'Bellegarde', '1998-06-27', N'Midfielder', 12, 27, N'France', 0),
(N'Matheus', N'Cunha', '1999-05-27', N'Forward', 12, 10, N'Brazil', 0),
(N'Hwang', N'Hee-chan', '1996-01-26', N'Forward', 12, 11, N'South Korea', 0),
(N'J?rgen', N'Strand Larsen', '2000-02-06', N'Forward', 12, 9, N'Norway', 0),
(N'Gon?alo', N'Guedes', '1996-11-29', N'Forward', 12, 18, N'Portugal', 0),
(N'Pablo', N'Sarabia', '1992-05-11', N'Forward', 12, 21, N'Spain', 0),
(N'Rodrigo', N'Gomes', '2003-07-07', N'Forward', 12, 19, N'Portugal', 0);

-- Переконайтеся, що Team_ID = 13 відповідає Bournemouth
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Kepa', N'Arrizabalaga', '1994-10-03', N'Goalkeeper', 13, 13, N'Spain', 0),
(N'Mark', N'Travers', '1999-05-18', N'Goalkeeper', 13, 42, N'Ireland', 0),
(N'Illia', N'Zabarnyi', '2002-09-01', N'Defender', 13, 27, N'Ukraine', 0),
(N'Marcos', N'Senesi', '1997-05-10', N'Defender', 13, 25, N'Argentina', 0),
(N'Milos', N'Kerkez', '2003-11-07', N'Defender', 13, 3, N'Hungary', 0),
(N'Dean', N'Huijsen', '2005-04-14', N'Defender', 13, 5, N'Spain', 0),
(N'Julian', N'Araujo', '2001-08-13', N'Defender', 13, 22, N'Mexico', 0),
(N'Adam', N'Smith', '1991-04-29', N'Defender', 13, 15, N'England', 0),
(N'James', N'Hill', '2002-01-10', N'Defender', 13, 23, N'England', 0),
(N'Lewis', N'Cook', '1997-02-03', N'Midfielder', 13, 4, N'England', 0),
(N'Ryan', N'Christie', '1995-02-22', N'Midfielder', 13, 10, N'Scotland', 0),
(N'Tyler', N'Adams', '1999-02-14', N'Midfielder', 13, 12, N'USA', 0),
(N'Alex', N'Scott', '2003-08-21', N'Midfielder', 13, 8, N'England', 0),
(N'Marcus', N'Tavernier', '1999-03-22', N'Midfielder', 13, 16, N'England', 0),
(N'Justin', N'Kluivert', '1999-05-05', N'Forward', 13, 19, N'Netherlands', 0),
(N'Antoine', N'Semenyo', '2000-01-07', N'Forward', 13, 24, N'Ghana', 0),
(N'Evanilson', N'Lima', '1999-10-06', N'Forward', 13, 9, N'Brazil', 0),
(N'Luis', N'Sinisterra', '1999-06-17', N'Forward', 13, 17, N'Colombia', 0),
(N'Enes', N'?nal', '1997-05-10', N'Forward', 13, 26, N'Turkey', 0),
(N'Dango', N'Ouattara', '2002-02-11', N'Forward', 13, 11, N'Burkina Faso', 0);

-- Переконайтеся, що Team_ID = 14 відповідає Brentford
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Mark', N'Flekken', '1993-06-13', N'Goalkeeper', 14, 1, N'Netherlands', 0),
(N'Hakon', N'Valdimarsson', '2001-10-13', N'Goalkeeper', 14, 13, N'Iceland', 0),
(N'Nathan', N'Collins', '2001-04-30', N'Defender', 14, 22, N'Ireland', 0),
(N'Ethan', N'Pinnock', '1993-05-29', N'Defender', 14, 5, N'Jamaica', 0),
(N'Kristoffer', N'Ajer', '1998-04-17', N'Defender', 14, 20, N'Norway', 0),
(N'Sepp', N'van den Berg', '2001-12-20', N'Defender', 14, 4, N'Netherlands', 0),
(N'Rico', N'Henry', '1997-07-08', N'Defender', 14, 3, N'England', 0),
(N'Mads', N'Roerslev', '1999-06-24', N'Defender', 14, 30, N'Denmark', 0),
(N'Aaron', N'Hickey', '2002-06-10', N'Defender', 14, 2, N'Scotland', 0),
(N'Christian', N'N?rgaard', '1994-03-10', N'Midfielder', 14, 6, N'Denmark', 0),
(N'Vitaly', N'Janelt', '1998-05-10', N'Midfielder', 14, 27, N'Germany', 0),
(N'Mathias', N'Jensen', '1996-01-01', N'Midfielder', 14, 8, N'Denmark', 0),
(N'Mikkel', N'Damsgaard', '2000-07-03', N'Midfielder', 14, 24, N'Denmark', 0),
(N'Yehor', N'Yarmoliuk', '2004-03-01', N'Midfielder', 14, 18, N'Ukraine', 0),
(N'Gustavo', N'Nunes', '2005-11-20', N'Forward', 14, 32, N'Brazil', 0),
(N'Bryan', N'Mbeumo', '1999-08-07', N'Forward', 14, 19, N'Cameroon', 0),
(N'Yoane', N'Wissa', '1996-09-03', N'Forward', 14, 11, N'DR Congo', 0),
(N'Kevin', N'Schade', '2001-11-27', N'Forward', 14, 7, N'Germany', 0),
(N'Igor', N'Thiago', '2001-06-26', N'Forward', 14, 9, N'Brazil', 0),
(N'Fabio', N'Carvalho', '2002-08-30', N'Forward', 14, 28, N'Portugal', 0);

-- Переконайтеся, що Team_ID = 15 відповідає Fulham
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Bernd', N'Leno', '1992-03-04', N'Goalkeeper', 15, 1, N'Germany', 0),
(N'Steven', N'Benda', '1998-10-01', N'Goalkeeper', 15, 23, N'Germany', 0),
(N'Joachim', N'Andersen', '1996-05-31', N'Defender', 15, 5, N'Denmark', 0),
(N'Calvin', N'Bassey', '1999-12-31', N'Defender', 15, 3, N'Nigeria', 0),
(N'Issa', N'Diop', '1997-01-09', N'Defender', 15, 31, N'France', 0),
(N'Antonee', N'Robinson', '1997-08-08', N'Defender', 15, 33, N'USA', 0),
(N'Kenny', N'Tete', '1995-10-09', N'Defender', 15, 2, N'Netherlands', 0),
(N'Timothy', N'Castagne', '1995-12-05', N'Defender', 15, 21, N'Belgium', 0),
(N'Jorge', N'Cuenca', '1999-11-17', N'Defender', 15, 15, N'Spain', 0),
(N'Sander', N'Berge', '1998-02-14', N'Midfielder', 15, 16, N'Norway', 0),
(N'Andreas', N'Pereira', '1996-01-01', N'Midfielder', 15, 15, N'Brazil', 0),
(N'Emile', N'Smith Rowe', '2000-07-28', N'Midfielder', 15, 32, N'England', 0),
(N'Harrison', N'Reed', '1995-01-27', N'Midfielder', 15, 6, N'England', 0),
(N'Sasa', N'Lukic', '1996-08-13', N'Midfielder', 15, 20, N'Serbia', 0),
(N'Tom', N'Cairney', '1991-01-20', N'Midfielder', 15, 10, N'Scotland', 0),
(N'Alex', N'Iwobi', '1996-05-03', N'Forward', 15, 17, N'Nigeria', 0),
(N'Adama', N'Traor?', '1996-01-25', N'Forward', 15, 11, N'Spain', 0),
(N'Harry', N'Wilson', '1997-03-22', N'Forward', 15, 8, N'Wales', 0),
(N'Ra?l', N'Jim?nez', '1991-05-05', N'Forward', 15, 7, N'Mexico', 0),
(N'Rodrigo', N'Muniz', '2001-05-04', N'Forward', 15, 9, N'Brazil', 0);

-- Переконайтеся, що Team_ID = 16 відповідає Nottingham Forest
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Matz', N'Sels', '1992-02-26', N'Goalkeeper', 16, 26, N'Belgium', 0),
(N'Carlos', N'Miguel', '1998-10-09', N'Goalkeeper', 16, 33, N'Brazil', 0),
(N'Murillo', N'Santiago', '2002-07-04', N'Defender', 16, 40, N'Brazil', 0),
(N'Nikola', N'Milenkovic', '1997-10-12', N'Defender', 16, 31, N'Serbia', 0),
(N'Andrew', N'Omobamidele', '2002-06-23', N'Defender', 16, 15, N'Ireland', 0),
(N'Morato', N'Rodrigues', '2001-06-30', N'Defender', 16, 4, N'Brazil', 0),
(N'Ola', N'Aina', '1996-10-08', N'Defender', 16, 34, N'Nigeria', 0),
(N'Neco', N'Williams', '2001-04-13', N'Defender', 16, 7, N'Wales', 0),
(N'Alex', N'Moreno', '1993-06-08', N'Defender', 16, 19, N'Spain', 0),
(N'Ibrahim', N'Sangar?', '1997-12-02', N'Midfielder', 16, 6, N'Ivory Coast', 0),
(N'Elliot', N'Anderson', '2002-11-06', N'Midfielder', 16, 8, N'Scotland', 0),
(N'Ryan', N'Yates', '1997-11-21', N'Midfielder', 16, 22, N'England', 0),
(N'Morgan', N'Gibbs-White', '2000-01-27', N'Midfielder', 16, 10, N'England', 0),
(N'James', N'Ward-Prowse', '1994-11-01', N'Midfielder', 16, 18, N'England', 0),
(N'Danilo', N'dos Santos', '2001-04-29', N'Midfielder', 16, 28, N'Brazil', 0),
(N'Nicol?s', N'Dom?nguez', '1998-06-28', N'Midfielder', 16, 16, N'Argentina', 0),
(N'Anthony', N'Elanga', '2002-04-27', N'Forward', 16, 21, N'Sweden', 0),
(N'Callum', N'Hudson-Odoi', '2000-11-07', N'Forward', 16, 14, N'England', 0),
(N'Chris', N'Wood', '1991-12-07', N'Forward', 16, 11, N'New Zealand', 0),
(N'Taiwo', N'Awoniyi', '1997-08-12', N'Forward', 16, 9, N'Nigeria', 0);

-- Переконайтеся, що Team_ID = 17 відповідає Everton
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Jordan', N'Pickford', '1994-03-07', N'Goalkeeper', 17, 1, N'England', 0),
(N'Jo?o', N'Virg?nia', '1999-10-10', N'Goalkeeper', 17, 12, N'Portugal', 0),
(N'James', N'Tarkowski', '1992-11-19', N'Defender', 17, 6, N'England', 0),
(N'Jarrad', N'Branthwaite', '2002-06-27', N'Defender', 17, 32, N'England', 0),
(N'Vitaliy', N'Mykolenko', '1999-05-29', N'Defender', 17, 19, N'Ukraine', 0),
(N'Nathan', N'Patterson', '2001-10-16', N'Defender', 17, 2, N'Scotland', 0),
(N'Michael', N'Keane', '1993-01-11', N'Defender', 17, 5, N'England', 0),
(N'Jake', N'O''Brien', '2001-05-15', N'Defender', 17, 15, N'Ireland', 0),
(N'Ashley', N'Young', '1985-07-09', N'Defender', 17, 18, N'England', 0),
(N'Idrissa', N'Gueye', '1989-09-26', N'Midfielder', 17, 27, N'Senegal', 0),
(N'Orel', N'Mangala', '1998-03-18', N'Midfielder', 17, 4, N'Belgium', 0),
(N'Abdoulaye', N'Doucour?', '1993-01-01', N'Midfielder', 17, 16, N'Mali', 0),
(N'James', N'Garner', '2001-03-13', N'Midfielder', 17, 37, N'England', 0),
(N'Tim', N'Iroegbunam', '2003-06-30', N'Midfielder', 17, 8, N'England', 0),
(N'Dwight', N'McNeil', '1999-11-22', N'Forward', 17, 7, N'England', 0),
(N'Iliman', N'Ndiaye', '2000-03-06', N'Forward', 17, 10, N'Senegal', 0),
(N'Jack', N'Harrison', '1996-11-20', N'Forward', 17, 11, N'England', 0),
(N'Dominic', N'Calvert-Lewin', '1997-03-16', N'Forward', 17, 9, N'England', 0),
(N'Beto', N'Betuncal', '1998-01-31', N'Forward', 17, 14, N'Portugal', 0),
(N'Youssef', N'Chermiti', '2004-05-24', N'Forward', 17, 28, N'Portugal', 0);

-- Переконайтеся, що Team_ID = 18 відповідає Leeds United
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Illan', N'Meslier', '2000-03-02', N'Goalkeeper', 18, 1, N'France', 0),
(N'Karl', N'Darlow', '1990-10-08', N'Goalkeeper', 18, 26, N'England', 0),
(N'Pascal', N'Struijk', '1999-08-11', N'Defender', 18, 5, N'Netherlands', 0),
(N'Joe', N'Rodon', '1997-10-22', N'Defender', 18, 6, N'Wales', 0),
(N'Maximilian', N'W?ber', '1998-02-04', N'Defender', 18, 39, N'Austria', 0),
(N'Junior', N'Firpo', '1996-08-22', N'Defender', 18, 3, N'Dominican Republic', 0),
(N'Jayden', N'Bogle', '2000-07-27', N'Defender', 18, 2, N'England', 0),
(N'Sam', N'Byram', '1993-09-16', N'Defender', 18, 25, N'England', 0),
(N'Isaac', N'Schmidt', '1999-12-07', N'Defender', 18, 33, N'Switzerland', 0),
(N'Ethan', N'Ampadu', '2000-09-14', N'Midfielder', 18, 4, N'Wales', 0),
(N'Ilia', N'Gruev', '2000-05-06', N'Midfielder', 18, 44, N'Bulgaria', 0),
(N'Ao', N'Tanaka', '1998-09-10', N'Midfielder', 18, 22, N'Japan', 0),
(N'Joe', N'Rothwell', '1995-01-11', N'Midfielder', 18, 8, N'England', 0),
(N'Brenden', N'Aaronson', '2000-10-22', N'Midfielder', 18, 11, N'USA', 0),
(N'Daniel', N'James', '1997-11-10', N'Forward', 18, 7, N'Wales', 0),
(N'Wilfried', N'Gnonto', '2003-11-05', N'Forward', 18, 29, N'Italy', 0),
(N'Manor', N'Solomon', '1999-07-24', N'Forward', 18, 14, N'Israel', 0),
(N'Largie', N'Ramazani', '2001-02-27', N'Forward', 18, 17, N'Belgium', 0),
(N'Mateo', N'Joseph', '2003-10-19', N'Forward', 18, 19, N'Spain', 0),
(N'Jo?l', N'Piroe', '1999-08-02', N'Forward', 18, 10, N'Netherlands', 0);

-- Переконайтеся, що Team_ID = 19 відповідає Burnley
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'James', N'Trafford', '2002-10-10', N'Goalkeeper', 19, 1, N'England', 0),
(N'Vaclav', N'Hladky', '1990-11-14', N'Goalkeeper', 19, 32, N'Czech Republic', 0),
(N'Maxime', N'Est?ve', '2002-05-26', N'Defender', 19, 5, N'France', 0),
(N'Jordan', N'Beyer', '2000-05-19', N'Defender', 19, 36, N'Germany', 0),
(N'Dara', N'O''Shea', '1999-03-04', N'Defender', 19, 2, N'Ireland', 0),
(N'Hjalmar', N'Ekdal', '1998-10-21', N'Defender', 19, 28, N'Sweden', 0),
(N'Connor', N'Roberts', '1995-09-23', N'Defender', 19, 14, N'Wales', 0),
(N'Lucas', N'Pires', '2001-03-24', N'Defender', 19, 23, N'Brazil', 0),
(N'Bashir', N'Humphreys', '2003-03-15', N'Defender', 19, 33, N'England', 0),
(N'Josh', N'Brownhill', '1995-12-19', N'Midfielder', 19, 8, N'England', 0),
(N'Josh', N'Cullen', '1996-04-07', N'Midfielder', 19, 24, N'Ireland', 0),
(N'Hannibal', N'Mejbri', '2003-01-21', N'Midfielder', 19, 42, N'Tunisia', 0),
(N'Aaron', N'Ramsey', '2003-01-21', N'Midfielder', 19, 21, N'England', 0),
(N'Luca', N'Koleosho', '2004-09-15', N'Forward', 19, 30, N'Italy', 0),
(N'Manuel', N'Benson', '1997-03-28', N'Forward', 19, 10, N'Belgium', 0),
(N'Jaidon', N'Anthony', '1999-12-01', N'Forward', 19, 16, N'England', 0),
(N'Lyle', N'Foster', '2000-09-03', N'Forward', 19, 17, N'South Africa', 0),
(N'Jay', N'Rodriguez', '1989-07-29', N'Forward', 19, 9, N'England', 0),
(N'Zian', N'Flemming', '1998-08-01', N'Forward', 19, 19, N'Netherlands', 0),
(N'Jeremy', N'Sarmiento', '2002-06-16', N'Forward', 19, 46, N'Ecuador', 0);

-- Переконайтеся, що Team_ID = 20 відповідає Sunderland
INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Anthony', N'Patterson', '2000-05-10', N'Goalkeeper', 20, 1, N'England', 0),
(N'Simon', N'Moore', '1990-05-19', N'Goalkeeper', 20, 21, N'England', 0),
(N'Luke', N'O''Nien', '1994-11-21', N'Defender', 20, 13, N'England', 0),
(N'Dan', N'Ballard', '1999-09-29', N'Defender', 20, 5, N'Northern Ireland', 0),
(N'Trai', N'Hume', '2002-03-18', N'Defender', 20, 32, N'Northern Ireland', 0),
(N'Dennis', N'Cirkin', '2002-04-06', N'Defender', 20, 3, N'England', 0),
(N'Aji', N'Alese', '2001-01-17', N'Defender', 20, 16, N'England', 0),
(N'Chris', N'Mepham', '1997-11-05', N'Defender', 20, 26, N'Wales', 0),
(N'Leo', N'Hjelde', '2003-08-26', N'Defender', 20, 33, N'Norway', 0),
(N'Dan', N'Neil', '2001-11-30', N'Midfielder', 20, 4, N'England', 0),
(N'Jobe', N'Bellingham', '2005-09-23', N'Midfielder', 20, 7, N'England', 0),
(N'Chris', N'Rigg', '2007-06-18', N'Midfielder', 20, 11, N'England', 0),
(N'Alan', N'Browne', '1995-04-15', N'Midfielder', 20, 8, N'Ireland', 0),
(N'Patrick', N'Roberts', '1997-02-05', N'Forward', 20, 10, N'England', 0),
(N'Romaine', N'Mundle', '2003-04-24', N'Forward', 20, 14, N'England', 0),
(N'Wilson', N'Isidor', '2000-08-27', N'Forward', 20, 18, N'France', 0),
(N'Eliezer', N'Mayenda', '2005-05-08', N'Forward', 20, 12, N'Spain', 0),
(N'Nazariy', N'Rusyn', '1998-10-25', N'Forward', 20, 15, N'Ukraine', 0),
(N'Aaron', N'Connolly', '2000-01-28', N'Forward', 20, 44, N'Ireland', 0),
(N'Milan', N'Aleksic', '2005-08-30', N'Midfielder', 20, 19, N'Serbia', 0);

INSERT INTO Referee (Name, Surname, Country)
VALUES 
(N'Michael', N'Oliver', N'England'),
(N'Anthony', N'Taylor', N'England'),
(N'Paul', N'Tierney', N'England'),
(N'Chris', N'Kavanagh', N'England'),
(N'Simon', N'Hooper', N'England'),
(N'Jarred', N'Gillett', N'Australia'), -- Працює в системі АПЛ
(N'Robert', N'Jones', N'England'),
(N'Andrew', N'Madley', N'England'),
(N'David', N'Coote', N'England'),
(N'John', N'Brooks', N'England');















INSERT INTO Team (Name, City, Champ_ID, FoundedYear, ShortName)
VALUES 
(N'Real Madrid', N'Madrid', 2, 1902, N'RMA'),
(N'FC Barcelona', N'Barcelona', 2, 1899, N'FCB'),
(N'Atl?tico Madrid', N'Madrid', 2, 1903, N'ATM'),
(N'Girona FC', N'Girona', 2, 1930, N'GIR'),
(N'Athletic Bilbao', N'Bilbao', 2, 1898, N'ATH'),
(N'Real Sociedad', N'San Sebasti?n', 2, 1909, N'RSO'),
(N'Real Betis', N'Seville', 2, 1907, N'BET'),
(N'Villarreal CF', N'Villarreal', 2, 1923, N'VIL'),
(N'Valencia CF', N'Valencia', 2, 1919, N'VCF'),
(N'Deportivo Alav?s', N'Vitoria-Gasteiz', 2, 1921, N'ALA'),
(N'CA Osasuna', N'Pamplona', 2, 1920, N'OSA'),
(N'Getafe CF', N'Getafe', 2, 1983, N'GET'),
(N'Celta Vigo', N'Vigo', 2, 1923, N'CEL'),
(N'Sevilla FC', N'Seville', 2, 1890, N'SEV'),
(N'RCD Mallorca', N'Palma', 2, 1916, N'MLL'),
(N'UD Las Palmas', N'Las Palmas', 2, 1949, N'LPA'),
(N'Rayo Vallecano', N'Madrid', 2, 1924, N'RAY'),
(N'Legan?s', N'Legan?s', 2, 1928, N'LEG'),
(N'Real Valladolid', N'Valladolid', 2, 1928, N'VLL'),
(N'RCD Espanyol', N'Barcelona', 2, 1900, N'ESP');

INSERT INTO Stadium (Name, City, Capacity)
VALUES 
(N'Santiago Bernab?u', N'Madrid', 81044),
(N'Spotify Camp Nou', N'Barcelona', 105000),
(N'C?vitas Metropolitano', N'Madrid', 70460),
(N'Montilivi', N'Girona', 14624),
(N'San Mam?s', N'Bilbao', 53289),
(N'Reale Arena', N'San Sebasti?n', 39313),
(N'Benito Villamar?n', N'Seville', 60721),
(N'Estadio de la Cer?mica', N'Villarreal', 23000),
(N'Mestalla', N'Valencia', 49430),
(N'Mendizorrotza', N'Vitoria-Gasteiz', 19840),
(N'El Sadar', N'Pamplona', 23576),
(N'Coliseum', N'Getafe', 16500),
(N'Abanca-Bala?dos', N'Vigo', 24791),
(N'Ram?n S?nchez Pizju?n', N'Seville', 42714),
(N'Estadi Mallorca Son Moix', N'Palma', 23142),
(N'Estadio Gran Canaria', N'Las Palmas', 32400),
(N'Estadio de Vallecas', N'Madrid', 14708),
(N'Estadio Municipal de Butarque', N'Legan?s', 12450),
(N'Estadio Jos? Zorrilla', N'Valladolid', 27618),
(N'RCDE Stadium', N'Barcelona', 40000);


INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Thibaut', N'Courtois', '1992-05-11', N'Goalkeeper', 22, 1, N'Belgium', 0),
(N'Andriy', N'Lunin', '1999-02-11', N'Goalkeeper', 22, 13, N'Ukraine', 0),
(N'Dani', N'Carvajal', '1992-01-11', N'Defender', 22, 2, N'Spain', 0),
(N'?der', N'Milit?o', '1998-01-18', N'Defender', 22, 3, N'Brazil', 0),
(N'Antonio', N'R?diger', '1993-03-03', N'Defender', 22, 22, N'Germany', 0),
(N'David', N'Alaba', '1992-06-24', N'Defender', 22, 4, N'Austria', 0),
(N'Ferland', N'Mendy', '1995-06-08', N'Defender', 22, 23, N'France', 0),
(N'Fran', N'Garc?a', '1999-08-14', N'Defender', 22, 20, N'Spain', 0),
(N'Jude', N'Bellingham', '2003-06-29', N'Midfielder', 22, 5, N'England', 0),
(N'Federico', N'Valverde', '1998-07-22', N'Midfielder', 22, 8, N'Uruguay', 0),
(N'Eduardo', N'Camavinga', '2002-11-10', N'Midfielder', 22, 6, N'France', 0),
(N'Aur?lien', N'Tchouam?ni', '2000-01-27', N'Midfielder', 22, 14, N'France', 0),
(N'Luka', N'Modri?', '1985-09-09', N'Midfielder', 22, 10, N'Croatia', 0),
(N'Arda', N'G?ler', '2005-02-25', N'Midfielder', 22, 15, N'Turkey', 0),
(N'Vin?cius', N'J?nior', '2000-07-12', N'Forward', 22, 7, N'Brazil', 0),
(N'Rodrygo', N'Goes', '2001-01-09', N'Forward', 22, 11, N'Brazil', 0),
(N'Kylian', N'Mbapp?', '1998-12-20', N'Forward', 22, 9, N'France', 0),
(N'Endrick', N'Felipe', '2006-07-21', N'Forward', 22, 16, N'Brazil', 0),
(N'Brahim', N'D?az', '1999-08-03', N'Forward', 22, 21, N'Morocco', 0),
(N'Lucas', N'V?zquez', '1991-07-01', N'Defender', 22, 17, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Marc-Andr?', N'ter Stegen', '1992-04-30', N'Goalkeeper', 23, 1, N'Germany', 0),
(N'I?aki', N'Pe?a', '1999-03-02', N'Goalkeeper', 23, 13, N'Spain', 0),
(N'Pau', N'Cubars?', '2007-01-22', N'Defender', 23, 2, N'Spain', 0),
(N'Alejandro', N'Balde', '2003-10-18', N'Defender', 23, 3, N'Spain', 0),
(N'Ronald', N'Ara?jo', '1999-03-07', N'Defender', 23, 4, N'Uruguay', 0),
(N'??igo', N'Mart?nez', '1991-05-17', N'Defender', 23, 5, N'Spain', 0),
(N'Jules', N'Kound?', '1998-11-12', N'Defender', 23, 23, N'France', 0),
(N'Andreas', N'Christensen', '1996-04-10', N'Defender', 23, 15, N'Denmark', 0),
(N'Gavi', N'P?ez', '2004-08-05', N'Midfielder', 23, 6, N'Spain', 0),
(N'Pedri', N'Gonz?lez', '2002-11-25', N'Midfielder', 23, 8, N'Spain', 0),
(N'Frenkie', N'de Jong', '1997-05-12', N'Midfielder', 23, 21, N'Netherlands', 0),
(N'?lkay', N'G?ndo?an', '1990-10-24', N'Midfielder', 23, 22, N'Germany', 0),
(N'Ferm?n', N'L?pez', '2003-05-11', N'Midfielder', 23, 16, N'Spain', 0),
(N'Marc', N'Casad?', '2003-09-14', N'Midfielder', 23, 17, N'Spain', 0),
(N'Lamine', N'Yamal', '2007-07-13', N'Forward', 23, 19, N'Spain', 0),
(N'Robert', N'Lewandowski', '1988-08-21', N'Forward', 23, 9, N'Poland', 0),
(N'Raphinha', N'Dias', '1996-12-14', N'Forward', 23, 11, N'Brazil', 0),
(N'Ferran', N'Torres', '2000-02-29', N'Forward', 23, 7, N'Spain', 0),
(N'Ansu', N'Fati', '2002-10-31', N'Forward', 23, 10, N'Spain', 0),
(N'Vitor', N'Roque', '2005-02-28', N'Forward', 23, 18, N'Brazil', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Jan', N'Oblak', '1993-01-07', N'Goalkeeper', 24, 13, N'Slovenia', 0),
(N'Juan', N'Musso', '1994-05-13', N'Goalkeeper', 24, 1, N'Argentina', 0),
(N'Jos? Mar?a', N'Gim?nez', '1995-01-20', N'Defender', 24, 2, N'Uruguay', 0),
(N'Robin', N'Le Normand', '1996-11-11', N'Defender', 24, 24, N'Spain', 0),
(N'Axel', N'Witsel', '1989-01-12', N'Defender', 24, 20, N'Belgium', 0),
(N'Nahuel', N'Molina', '1998-04-06', N'Defender', 24, 16, N'Argentina', 0),
(N'Samuel', N'Lino', '1999-12-23', N'Defender', 24, 12, N'Brazil', 0),
(N'C?sar', N'Azpilicueta', '1989-08-28', N'Defender', 24, 3, N'Spain', 0),
(N'Reinildo', N'Mandava', '1994-01-21', N'Defender', 24, 23, N'Mozambique', 0),
(N'Koke', N'Resurrecci?n', '1992-01-08', N'Midfielder', 24, 6, N'Spain', 0),
(N'Marcos', N'Llorente', '1995-01-30', N'Midfielder', 24, 14, N'Spain', 0),
(N'Rodrigo', N'De Paul', '1994-05-24', N'Midfielder', 24, 5, N'Argentina', 0),
(N'Conor', N'Gallagher', '2000-02-06', N'Midfielder', 24, 4, N'England', 0),
(N'Pablo', N'Barrios', '2003-06-15', N'Midfielder', 24, 8, N'Spain', 0),
(N'Thomas', N'Lemar', '1995-11-12', N'Midfielder', 24, 11, N'France', 0),
(N'Antoine', N'Griezmann', '1991-03-21', N'Forward', 24, 7, N'France', 0),
(N'Juli?n', N'?lvarez', '2000-01-31', N'Forward', 24, 19, N'Argentina', 0),
(N'Alexander', N'S?rloth', '1995-12-05', N'Forward', 24, 9, N'Norway', 0),
(N'?ngel', N'Correa', '1995-03-09', N'Forward', 24, 10, N'Argentina', 0),
(N'Giuliano', N'Simeone', '2002-12-18', N'Forward', 24, 22, N'Argentina', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Paulo', N'Gazzaniga', '1992-01-02', N'Goalkeeper', 25, 13, N'Argentina', 0),
(N'Pau', N'L?pez', '1994-12-13', N'Goalkeeper', 25, 1, N'Spain', 0),
(N'Daley', N'Blind', '1990-03-09', N'Defender', 25, 17, N'Netherlands', 0),
(N'Miguel', N'Guti?rrez', '2001-07-27', N'Defender', 25, 3, N'Spain', 0),
(N'Ladislav', N'Krej??', '1999-04-20', N'Defender', 25, 18, N'Czech Republic', 0),
(N'Alejandro', N'Franc?s', '2002-08-01', N'Defender', 25, 16, N'Spain', 0),
(N'David', N'L?pez', '1989-10-09', N'Defender', 25, 5, N'Spain', 0),
(N'Arnau', N'Mart?nez', '2003-04-25', N'Defender', 25, 4, N'Spain', 0),
(N'Donny', N'van de Beek', '1997-04-18', N'Midfielder', 25, 6, N'Netherlands', 0),
(N'Oriol', N'Romeu', '1991-09-24', N'Midfielder', 25, 14, N'Spain', 0),
(N'Yangel', N'Herrera', '1998-01-07', N'Midfielder', 25, 21, N'Venezuela', 0),
(N'Iv?n', N'Mart?n', '1999-02-14', N'Midfielder', 25, 23, N'Spain', 0),
(N'Jhon', N'Sol?s', '2004-10-03', N'Midfielder', 25, 22, N'Colombia', 0),
(N'Viktor', N'Tsygankov', '1997-11-15', N'Forward', 25, 8, N'Ukraine', 0),
(N'Bojan', N'Miovski', '1999-06-24', N'Forward', 25, 19, N'North Macedonia', 0),
(N'Abel', N'Ruiz', '2000-01-28', N'Forward', 25, 9, N'Spain', 0),
(N'Arnaut', N'Danjuma', '1997-01-31', N'Forward', 25, 11, N'Netherlands', 0),
(N'Bryan', N'Gil', '2001-02-11', N'Forward', 25, 20, N'Spain', 0),
(N'Portu', N'Manzanera', '1992-05-21', N'Forward', 25, 7, N'Spain', 0),
(N'Gabriel', N'Misehouy', '2005-07-18', N'Midfielder', 25, 27, N'Netherlands', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Unai', N'Sim?n', '1997-06-11', N'Goalkeeper', 26, 1, N'Spain', 0),
(N'Julen', N'Agirrezabala', '2000-12-26', N'Goalkeeper', 26, 13, N'Spain', 0),
(N'Dani', N'Vivian', '1999-07-05', N'Defender', 26, 3, N'Spain', 0),
(N'Aitor', N'Paredes', '2000-04-29', N'Defender', 26, 4, N'Spain', 0),
(N'Yeray', N'?lvarez', '1995-01-24', N'Defender', 26, 5, N'Spain', 0),
(N'Andoni', N'Gorosabel', '1996-08-04', N'Defender', 26, 2, N'Spain', 0),
(N'Yuri', N'Berchiche', '1990-02-10', N'Defender', 26, 17, N'Spain', 0),
(N'I?igo', N'Lekue', '1993-05-04', N'Defender', 26, 15, N'Spain', 0),
(N'?scar', N'de Marcos', '1989-04-14', N'Defender', 26, 18, N'Spain', 0),
(N'Be?at', N'Prados', '2001-02-08', N'Midfielder', 26, 24, N'Spain', 0),
(N'Mikel', N'Vesga', '1993-04-08', N'Midfielder', 26, 6, N'Spain', 0),
(N'??igo', N'Ruiz de Galarreta', '1993-08-06', N'Midfielder', 26, 16, N'Spain', 0),
(N'Oihan', N'Sancet', '2000-04-25', N'Midfielder', 26, 8, N'Spain', 0),
(N'Unai', N'G?mez', '2003-05-25', N'Midfielder', 26, 20, N'Spain', 0),
(N'Ander', N'Herrera', '1989-08-14', N'Midfielder', 26, 21, N'Spain', 0),
(N'Nico', N'Williams', '2002-07-12', N'Forward', 26, 11, N'Spain', 0),
(N'I?aki', N'Williams', '1994-06-15', N'Forward', 26, 9, N'Ghana', 0),
(N'?lvaro', N'Djal?', '1999-08-16', N'Forward', 26, 12, N'Spain', 0),
(N'Gorka', N'Guruzeta', '1996-09-12', N'Forward', 26, 19, N'Spain', 0),
(N'Alex', N'Berenguer', '1995-07-04', N'Forward', 26, 7, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'?lex', N'Remiro', '1995-03-24', N'Goalkeeper', 27, 1, N'Spain', 0),
(N'Unai', N'Marrero', '2001-10-09', N'Goalkeeper', 27, 13, N'Spain', 0),
(N'Igor', N'Zubeldia', '1997-03-30', N'Defender', 27, 5, N'Spain', 0),
(N'Nayef', N'Aguerd', '1996-03-30', N'Defender', 27, 21, N'Morocco', 0),
(N'Jon', N'Pacheco', '2001-01-08', N'Defender', 27, 20, N'Spain', 0),
(N'Hamari', N'Traor?', '1992-01-27', N'Defender', 27, 18, N'Mali', 0),
(N'?lvaro', N'Odriozola', '1995-12-14', N'Defender', 27, 2, N'Spain', 0),
(N'Aihen', N'Mu?oz', '1997-08-16', N'Defender', 27, 12, N'Spain', 0),
(N'Sergio', N'G?mez', '2000-09-04', N'Defender', 27, 17, N'Spain', 0),
(N'Mart?n', N'Zubimendi', '1999-02-02', N'Midfielder', 27, 4, N'Spain', 0),
(N'Brais', N'M?ndez', '1997-01-07', N'Midfielder', 27, 23, N'Spain', 0),
(N'Luka', N'Su?i?', '2002-09-08', N'Midfielder', 27, 22, N'Croatia', 0),
(N'Be?at', N'Turrientes', '2002-01-31', N'Midfielder', 27, 16, N'Spain', 0),
(N'Arsen', N'Zakharyan', '2003-05-26', N'Midfielder', 27, 15, N'Armenia', 0),
(N'Takefusa', N'Kubo', '2001-06-04', N'Forward', 27, 14, N'Japan', 0),
(N'Mikel', N'Oyarzabal', '1997-04-21', N'Forward', 27, 10, N'Spain', 0),
(N'Sheraldo', N'Becker', '1995-02-09', N'Forward', 27, 11, N'Suriname', 0),
(N'Orri', N'?skarsson', '2004-08-29', N'Forward', 27, 9, N'Iceland', 0),
(N'Umar', N'Sadiq', '1997-02-02', N'Forward', 27, 19, N'Nigeria', 0),
(N'Ander', N'Barrenetxea', '2001-12-27', N'Forward', 27, 7, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Rui', N'Silva', '1994-02-07', N'Goalkeeper', 28, 1, N'Portugal', 0),
(N'Fran', N'Vieites', '1999-05-07', N'Goalkeeper', 28, 13, N'Spain', 0),
(N'Diego', N'Llorente', '1993-08-16', N'Defender', 28, 3, N'Spain', 0),
(N'Natan', N'Bernardo', '2001-02-06', N'Defender', 28, 6, N'Brazil', 0),
(N'Marc', N'Bartra', '1991-01-15', N'Defender', 28, 5, N'Spain', 0),
(N'H?ctor', N'Beller?n', '1995-03-19', N'Defender', 28, 2, N'Spain', 0),
(N'Romain', N'Perraud', '1997-09-22', N'Defender', 28, 15, N'France', 0),
(N'Youssouf', N'Sabaly', '1993-03-05', N'Defender', 28, 23, N'Senegal', 0),
(N'Ricardo', N'Rodr?guez', '1992-08-25', N'Defender', 28, 12, N'Switzerland', 0),
(N'Marc', N'Roca', '1996-11-26', N'Midfielder', 28, 21, N'Spain', 0),
(N'Johnny', N'Cardoso', '2001-09-20', N'Midfielder', 28, 4, N'USA', 0),
(N'William', N'Carvalho', '1992-04-07', N'Midfielder', 28, 14, N'Portugal', 0),
(N'Sergi', N'Altimira', '2001-08-25', N'Midfielder', 28, 16, N'Spain', 0),
(N'Pablo', N'Fornals', '1996-02-22', N'Midfielder', 28, 18, N'Spain', 0),
(N'Isco', N'Alarc?n', '1992-04-21', N'Midfielder', 28, 22, N'Spain', 0),
(N'Giovani', N'Lo Celso', '1996-04-09', N'Midfielder', 28, 20, N'Argentina', 0),
(N'Abde', N'Ezzalzouli', '2001-12-17', N'Forward', 28, 10, N'Morocco', 0),
(N'Chimy', N'?vila', '1994-02-06', N'Forward', 28, 9, N'Argentina', 0),
(N'Vitor', N'Roque', '2005-02-28', N'Forward', 28, 8, N'Brazil', 0),
(N'C?dric', N'Bakambu', '1991-04-11', N'Forward', 28, 11, N'DR Congo', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Diego', N'Conde', '1998-10-28', N'Goalkeeper', 29, 13, N'Spain', 0),
(N'Luiz', N'J?nior', '2001-01-14', N'Goalkeeper', 29, 1, N'Brazil', 0),
(N'Eric', N'Bailly', '1994-04-12', N'Defender', 29, 4, N'Ivory Coast', 0),
(N'Logan', N'Costa', '2001-04-01', N'Defender', 29, 2, N'Cape Verde', 0),
(N'Ra?l', N'Albiol', '1985-09-04', N'Defender', 29, 3, N'Spain', 0),
(N'Juan', N'Foyth', '1998-01-12', N'Defender', 29, 8, N'Argentina', 0),
(N'Willy', N'Kambwala', '2004-08-25', N'Defender', 29, 12, N'France', 0),
(N'Sergi', N'Cardona', '1999-07-08', N'Defender', 29, 23, N'Spain', 0),
(N'Kiko', N'Femen?a', '1991-02-02', N'Defender', 29, 17, N'Spain', 0),
(N'Dani', N'Parejo', '1989-04-16', N'Midfielder', 29, 10, N'Spain', 0),
(N'Santi', N'Comesa?a', '1996-10-05', N'Midfielder', 29, 14, N'Spain', 0),
(N'Pape', N'Gueye', '1999-01-24', N'Midfielder', 29, 18, N'Senegal', 0),
(N'?lex', N'Baena', '2001-07-20', N'Midfielder', 29, 16, N'Spain', 0),
(N'Ram?n', N'Terrats', '2000-10-18', N'Midfielder', 29, 20, N'Spain', 0),
(N'Denis', N'Su?rez', '1994-01-06', N'Midfielder', 29, 6, N'Spain', 0),
(N'Gerard', N'Moreno', '1992-04-07', N'Forward', 29, 7, N'Spain', 0),
(N'Thierno', N'Barry', '2002-10-21', N'Forward', 29, 9, N'France', 0),
(N'Ayoze', N'P?rez', '1993-07-29', N'Forward', 29, 22, N'Spain', 0),
(N'Nicolas', N'P?p?', '1995-05-29', N'Forward', 29, 19, N'Ivory Coast', 0),
(N'Y?remy', N'Pino', '2002-10-20', N'Forward', 29, 21, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Giorgi', N'Mamardashvili', '2000-09-29', N'Goalkeeper', 30, 25, N'Georgia', 0),
(N'Stole', N'Dimitrievski', '1993-12-25', N'Goalkeeper', 30, 1, N'North Macedonia', 0),
(N'Cristhian', N'Mosquera', '2004-06-27', N'Defender', 30, 3, N'Spain', 0),
(N'C?sar', N'T?rrega', '2002-02-26', N'Defender', 30, 15, N'Spain', 0),
(N'Mouctar', N'Diakhaby', '1996-12-19', N'Defender', 20, 4, N'Guinea', 0),
(N'Jos?', N'Gay?', '1995-05-25', N'Defender', 30, 14, N'Spain', 0),
(N'Thierry', N'Correia', '1999-03-09', N'Defender', 30, 12, N'Portugal', 0),
(N'Dimitri', N'Foulquier', '1993-03-23', N'Defender', 30, 20, N'France', 0),
(N'Jes?s', N'V?zquez', '2003-01-02', N'Defender', 30, 21, N'Spain', 0),
(N'Pepelu', N'Garc?a', '1998-08-11', N'Midfielder', 30, 18, N'Spain', 0),
(N'Javi', N'Guerra', '2003-05-13', N'Midfielder', 30, 8, N'Spain', 0),
(N'Enzo', N'Barrenechea', '2001-05-22', N'Midfielder', 30, 5, N'Argentina', 0),
(N'Andr?', N'Almeida', '2000-05-30', N'Midfielder', 30, 10, N'Portugal', 0),
(N'Hugo', N'Guillam?n', '2000-01-31', N'Midfielder', 30, 6, N'Spain', 0),
(N'Fran', N'P?rez', '2002-09-09', N'Midfielder', 30, 23, N'Spain', 0),
(N'Diego', N'L?pez', '2002-05-13', N'Forward', 30, 16, N'Spain', 0),
(N'Luis', N'Rioja', '1993-10-16', N'Forward', 30, 17, N'Spain', 0),
(N'Hugo', N'Duro', '1999-11-10', N'Forward', 30, 9, N'Spain', 0),
(N'Rafa', N'Mir', '1997-06-18', N'Forward', 30, 11, N'Spain', 0),
(N'Dani', N'G?mez', '1998-07-30', N'Forward', 30, 19, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Antonio', N'Sivera', '1996-03-08', N'Goalkeeper', 31, 1, N'Spain', 0),
(N'Jes?s', N'Owono', '2001-03-01', N'Goalkeeper', 31, 31, N'Equatorial Guinea', 0),
(N'Abdel', N'Abqar', '1999-03-10', N'Defender', 31, 5, N'Morocco', 0),
(N'Aleksandar', N'Sedlar', '1991-12-13', N'Defender', 31, 4, N'Serbia', 0),
(N'Santiago', N'Mouri?o', '2002-02-13', N'Defender', 31, 12, N'Uruguay', 0),
(N'Moussa', N'Diara', '2000-11-10', N'Defender', 31, 22, N'Mali', 0),
(N'Nahuel', N'Tenaglia', '1996-02-21', N'Defender', 31, 14, N'Argentina', 0),
(N'Hugo', N'Novoa', '2003-01-24', N'Defender', 31, 2, N'Spain', 0),
(N'Manu', N'S?nchez', '2000-08-24', N'Defender', 31, 3, N'Spain', 0),
(N'Ander', N'Guevara', '1997-07-07', N'Midfielder', 31, 6, N'Spain', 0),
(N'Antonio', N'Blanco', '2000-07-23', N'Midfielder', 31, 8, N'Spain', 0),
(N'Jon', N'Guridi', '1995-02-28', N'Midfielder', 31, 18, N'Spain', 0),
(N'Joan', N'Jord?n', '1994-07-06', N'Midfielder', 31, 24, N'Spain', 0),
(N'Carlos', N'Benav?dez', '1998-03-30', N'Midfielder', 31, 23, N'Uruguay', 0),
(N'Luka', N'Romero', '2004-11-18', N'Forward', 31, 20, N'Argentina', 0),
(N'Tom?s', N'Conechny', '1998-03-30', N'Forward', 31, 10, N'Argentina', 0),
(N'Carlos', N'Vicente', '1999-04-23', N'Forward', 31, 7, N'Spain', 0),
(N'Stoichkov', N'S?nchez', '1993-11-05', N'Forward', 31, 19, N'Spain', 0),
(N'Toni', N'Mart?nez', '1997-06-30', N'Forward', 31, 9, N'Spain', 0),
(N'Asier', N'Villalibre', '1997-09-30', N'Forward', 31, 11, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Sergio', N'Herrera', '1993-06-05', N'Goalkeeper', 32, 1, N'Spain', 0),
(N'Aitor', N'Fern?ndez', '1991-05-03', N'Goalkeeper', 32, 13, N'Spain', 0),
(N'Alejandro', N'Catena', '1994-10-28', N'Defender', 32, 24, N'Spain', 0),
(N'Enzo', N'Boyomo', '2001-10-07', N'Defender', 32, 22, N'Cameroon', 0),
(N'Unai', N'Garc?a', '1992-02-03', N'Defender', 32, 4, N'Spain', 0),
(N'Herrando', N'Jorge', '2001-03-04', N'Defender', 32, 28, N'Spain', 0),
(N'Jes?s', N'Areso', '1999-07-02', N'Defender', 32, 12, N'Spain', 0),
(N'Rub?n', N'Pe?a', '1991-07-18', N'Defender', 32, 15, N'Spain', 0),
(N'Abel', N'Bretones', '2000-08-21', N'Defender', 32, 23, N'Spain', 0),
(N'Lucas', N'Torr?', '1994-07-19', N'Midfielder', 32, 6, N'Spain', 0),
(N'Jon', N'Moncayola', '1998-05-13', N'Midfielder', 32, 7, N'Spain', 0),
(N'Iker', N'Mu?oz', '2002-09-05', N'Midfielder', 32, 34, N'Spain', 0),
(N'Aimar', N'Oroz', '2001-11-27', N'Midfielder', 32, 10, N'Spain', 0),
(N'Moi', N'G?mez', '1994-06-23', N'Midfielder', 32, 16, N'Spain', 0),
(N'Rub?n', N'Garc?a', '1993-07-14', N'Midfielder', 32, 14, N'Spain', 0),
(N'Bryan', N'Zaragoza', '2001-09-09', N'Forward', 32, 19, N'Spain', 0),
(N'Ante', N'Budimir', '1991-07-22', N'Forward', 32, 17, N'Croatia', 0),
(N'Ra?l', N'Garc?a de Haro', '2000-11-03', N'Forward', 32, 9, N'Spain', 0),
(N'Jose', N'Arnaiz', '1995-04-15', N'Forward', 32, 20, N'Spain', 0),
(N'Iker', N'Benito', '2002-10-10', N'Forward', 32, 27, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'David', N'Soria', '1993-04-04', N'Goalkeeper', 33, 13, N'Spain', 0),
(N'Ji??', N'Let??ek', '1999-01-09', N'Goalkeeper', 33, 1, N'Czech Republic', 0),
(N'Djen?', N'Dakonam', '1991-12-31', N'Defender', 33, 2, N'Togo', 0),
(N'Omar', N'Alderete', '1996-12-26', N'Defender', 33, 15, N'Paraguay', 0),
(N'Juan', N'Berrocal', '1999-02-05', N'Defender', 33, 4, N'Spain', 0),
(N'Domingos', N'Duarte', '1995-03-10', N'Defender', 33, 22, N'Portugal', 0),
(N'Diego', N'Rico', '1993-02-23', N'Defender', 33, 16, N'Spain', 0),
(N'Fabrizio', N'Angileri', '1994-01-23', N'Defender', 33, 3, N'Argentina', 0),
(N'Allan', N'Nyom', '1988-05-10', N'Defender', 33, 12, N'Cameroon', 0),
(N'Nemanja', N'Maksimovi?', '1995-01-26', N'Midfielder', 33, 20, N'Serbia', 0),
(N'Luis', N'Milla', '1994-10-07', N'Midfielder', 33, 5, N'Spain', 0),
(N'Mauro', N'Arambarri', '1995-09-30', N'Midfielder', 33, 8, N'Uruguay', 0),
(N'Yellu', N'Santiago', '2004-05-25', N'Midfielder', 33, 21, N'Spain', 0),
(N'Carles', N'Ale??', '1998-01-05', N'Midfielder', 33, 11, N'Spain', 0),
(N'?lex', N'Sola', '1999-06-09', N'Midfielder', 33, 7, N'Spain', 0),
(N'Chrisantus', N'Uche', '2003-05-19', N'Midfielder', 33, 6, N'Nigeria', 0),
(N'Borja', N'Mayoral', '1997-04-05', N'Forward', 33, 9, N'Spain', 0),
(N'Bertu?', N'Y?ld?r?m', '2002-01-12', N'Forward', 33, 19, N'Turkey', 0),
(N'?lvaro', N'Rodr?guez', '2004-07-14', N'Forward', 33, 18, N'Uruguay', 0),
(N'Peter', N'Gonz?lez', '2002-07-25', N'Forward', 33, 17, N'Dominican Republic', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Vicente', N'Guaita', '1987-01-10', N'Goalkeeper', 34, 13, N'Spain', 0),
(N'Iv?n', N'Villar', '1997-07-09', N'Goalkeeper', 34, 1, N'Spain', 0),
(N'Carl', N'Starfelt', '1995-06-01', N'Defender', 34, 2, N'Sweden', 0),
(N'Javi', N'Rodr?guez', '2003-06-26', N'Defender', 34, 32, N'Spain', 0),
(N'Oscar', N'Mingueza', '1999-05-13', N'Defender', 34, 3, N'Spain', 0),
(N'Marcos', N'Alonso', '1990-12-28', N'Defender', 34, 20, N'Spain', 0),
(N'Mihailo', N'Risti?', '1995-10-31', N'Defender', 34, 21, N'Serbia', 0),
(N'Hugo', N'?lvarez', '2003-07-02', N'Defender', 34, 33, N'Spain', 0),
(N'Fran', N'Beltr?n', '1999-02-03', N'Midfielder', 34, 8, N'Spain', 0),
(N'Ilaix', N'Moriba', '2003-01-19', N'Midfielder', 34, 6, N'Guinea', 0),
(N'Hugo', N'Sotelo', '2003-12-19', N'Midfielder', 34, 28, N'Spain', 0),
(N'Dami?n', N'Rodr?guez', '2003-03-17', N'Midfielder', 34, 27, N'Spain', 0),
(N'Williot', N'Swedberg', '2004-02-01', N'Midfielder', 34, 19, N'Sweden', 0),
(N'Luca', N'de la Torre', '1998-05-23', N'Midfielder', 34, 14, N'USA', 0),
(N'Iago', N'Aspas', '1987-08-01', N'Forward', 34, 10, N'Spain', 0),
(N'Borja', N'Iglesias', '1993-01-17', N'Forward', 34, 7, N'Spain', 0),
(N'Jonathan', N'Bamba', '1996-03-26', N'Forward', 34, 17, N'Ivory Coast', 0),
(N'Tasos', N'Douvikas', '1999-08-02', N'Forward', 34, 9, N'Greece', 0),
(N'Alfon', N'Gonz?lez', '1999-05-04', N'Forward', 34, 12, N'Spain', 0),
(N'Pablo', N'Dur?n', '2001-05-25', N'Forward', 34, 24, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'?rjan', N'Nyland', '1990-09-10', N'Goalkeeper', 35, 13, N'Norway', 0),
(N'?lvaro', N'Fern?ndez', '1998-04-13', N'Goalkeeper', 35, 1, N'Spain', 0),
(N'Lo?c', N'Bad?', '2000-04-11', N'Defender', 35, 22, N'France', 0),
(N'Tanguy', N'Nianzou', '2002-06-07', N'Defender', 35, 14, N'France', 0),
(N'Kike', N'Salas', '2002-04-01', N'Defender', 35, 2, N'Spain', 0),
(N'Marcao', N'Teixeira', '1996-06-05', N'Defender', 35, 23, N'Brazil', 0),
(N'Gonzalo', N'Montiel', '1997-01-01', N'Defender', 35, 4, N'Argentina', 0),
(N'Valent?n', N'Barco', '2004-07-23', N'Defender', 35, 19, N'Argentina', 0),
(N'Adri?', N'Pedrosa', '1998-05-13', N'Defender', 35, 3, N'Spain', 0),
(N'Jos? ?ngel', N'Carmona', '2002-01-29', N'Defender', 35, 16, N'Spain', 0),
(N'Albert', N'Sambi Lokonga', '1999-10-22', N'Midfielder', 35, 12, N'Belgium', 0),
(N'Nemanja', N'Gudelj', '1991-11-16', N'Midfielder', 35, 6, N'Serbia', 0),
(N'Djibril', N'Sow', '1997-02-06', N'Midfielder', 35, 20, N'Switzerland', 0),
(N'Sa?l', N'??guez', '1994-11-21', N'Midfielder', 35, 17, N'Spain', 0),
(N'Lucien', N'Agoum?', '2002-02-09', N'Midfielder', 35, 18, N'France', 0),
(N'Suso', N'Fern?ndez', '1993-11-19', N'Forward', 35, 7, N'Spain', 0),
(N'Dodi', N'Lukebakio', '1997-09-24', N'Forward', 35, 11, N'Belgium', 0),
(N'Chidera', N'Ejuke', '1998-01-02', N'Forward', 35, 10, N'Nigeria', 0),
(N'Isaac', N'Romero', '2000-05-18', N'Forward', 35, 20, N'Spain', 0),
(N'Kelechi', N'Iheanacho', '1996-10-03', N'Forward', 35, 9, N'Nigeria', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Dominik', N'Greif', '1997-04-06', N'Goalkeeper', 36, 1, N'Slovakia', 0),
(N'Leo', N'Rom?n', '2000-07-06', N'Goalkeeper', 36, 13, N'Spain', 0),
(N'Antonio', N'Ra?llo', '1991-10-08', N'Defender', 36, 21, N'Spain', 0),
(N'Martin', N'Valjent', '1995-12-11', N'Defender', 36, 24, N'Slovakia', 0),
(N'Jos?', N'Copete', '1999-10-10', N'Defender', 36, 6, N'Spain', 0),
(N'Johan', N'Mojica', '1992-08-21', N'Defender', 36, 22, N'Colombia', 0),
(N'Pablo', N'Maffeo', '1997-07-12', N'Defender', 36, 18, N'Spain', 0),
(N'Mateu', N'Morey', '2000-03-02', N'Defender', 36, 2, N'Spain', 0),
(N'Toni', N'Lato', '1997-11-21', N'Defender', 36, 3, N'Spain', 0),
(N'Samu', N'Costa', '2000-11-27', N'Midfielder', 36, 12, N'Portugal', 0),
(N'Omar', N'Mascarell', '1993-02-02', N'Midfielder', 36, 5, N'Spain', 0),
(N'Manu', N'Morlanes', '1999-01-12', N'Midfielder', 36, 8, N'Spain', 0),
(N'Sergi', N'Darder', '1993-12-22', N'Midfielder', 36, 10, N'Spain', 0),
(N'Robert', N'Navarro', '2002-04-12', N'Midfielder', 36, 20, N'Spain', 0),
(N'Dani', N'Rodr?guez', '1988-06-06', N'Midfielder', 36, 14, N'Spain', 0),
(N'Vedat', N'Muriqi', '1994-04-24', N'Forward', 36, 7, N'Kosovo', 0),
(N'Cyle', N'Larin', '1995-04-17', N'Forward', 36, 17, N'Canada', 0),
(N'Takuma', N'Asano', '1994-11-10', N'Forward', 36, 11, N'Japan', 0),
(N'Abdon', N'Prats', '1992-12-07', N'Forward', 36, 9, N'Spain', 0),
(N'Valery', N'Fern?ndez', '1999-11-23', N'Forward', 36, 19, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Jasper', N'Cillessen', '1989-04-22', N'Goalkeeper', 37, 13, N'Netherlands', 0),
(N'Dinko', N'Horka?', '1999-03-11', N'Goalkeeper', 37, 1, N'Croatia', 0),
(N'Mika', N'M?rmol', '2001-07-01', N'Defender', 37, 15, N'Spain', 0),
(N'Alex', N'Su?rez', '1993-07-15', N'Defender', 37, 4, N'Spain', 0),
(N'Juanma', N'Herzog', '2004-05-13', N'Defender', 37, 28, N'Spain', 0),
(N'Scott', N'McKenna', '1996-11-12', N'Defender', 37, 3, N'Scotland', 0),
(N'?lex', N'Mu?oz', '1994-07-30', N'Defender', 37, 23, N'Spain', 0),
(N'Viti', N'Rozada', '1997-09-16', N'Defender', 37, 2, N'Spain', 0),
(N'Daley', N'Sinkgraven', '1995-07-04', N'Defender', 37, 18, N'Netherlands', 0),
(N'Kirian', N'Rodr?guez', '1996-03-05', N'Midfielder', 37, 20, N'Spain', 0),
(N'Javi', N'Mu?oz', '1995-02-28', N'Midfielder', 37, 5, N'Spain', 0),
(N'Enzo', N'Loiodice', '2000-11-27', N'Midfielder', 37, 12, N'France', 0),
(N'Alberto', N'Moleiro', '2003-09-30', N'Midfielder', 37, 10, N'Spain', 0),
(N'Jos?', N'Campa?a', '1993-05-31', N'Midfielder', 37, 8, N'Spain', 0),
(N'D?rio', N'Essugo', '2005-03-14', N'Midfielder', 37, 29, N'Portugal', 0),
(N'Sandro', N'Ram?rez', '1995-07-09', N'Forward', 37, 9, N'Spain', 0),
(N'Oliver', N'McBurnie', '1996-06-04', N'Forward', 37, 16, N'Scotland', 0),
(N'F?bio', N'Silva', '2002-07-19', N'Forward', 37, 37, N'Portugal', 0),
(N'Jaime', N'Mata', '1988-10-24', N'Forward', 37, 17, N'Spain', 0),
(N'Manu', N'Fuster', '1997-10-22', N'Forward', 37, 7, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Augusto', N'Batalla', '1996-04-30', N'Goalkeeper', 38, 13, N'Argentina', 0),
(N'Dani', N'C?rdenas', '1997-03-08', N'Goalkeeper', 38, 1, N'Spain', 0),
(N'Abdul', N'Mumin', '1998-06-06', N'Defender', 38, 16, N'Ghana', 0),
(N'Florian', N'Lejeune', '1991-05-20', N'Defender', 38, 24, N'France', 0),
(N'Aridane', N'Hern?ndez', '1989-03-23', N'Defender', 38, 5, N'Spain', 0),
(N'Pacha', N'Espino', '1992-01-05', N'Defender', 38, 22, N'Uruguay', 0),
(N'Andrei', N'Ra?iu', '1998-06-20', N'Defender', 38, 2, N'Romania', 0),
(N'Iv?n', N'Balliu', '1992-01-01', N'Defender', 38, 20, N'Albania', 0),
(N'Pep', N'Chavarr?a', '1998-04-10', N'Defender', 38, 3, N'Spain', 0),
(N'?scar', N'Valent?n', '1994-08-20', N'Midfielder', 38, 23, N'Spain', 0),
(N'Unai', N'L?pez', '1995-10-30', N'Midfielder', 38, 17, N'Spain', 0),
(N'Gerard', N'Gumbau', '1994-12-18', N'Midfielder', 38, 6, N'Spain', 0),
(N'Path?', N'Ciss', '1994-03-16', N'Midfielder', 38, 21, N'Senegal', 0),
(N'Isi', N'Palaz?n', '1994-12-27', N'Midfielder', 38, 7, N'Spain', 0),
(N'James', N'Rodr?guez', '1991-07-12', N'Midfielder', 38, 10, N'Colombia', 0),
(N'?lvaro', N'Garc?a', '1992-10-27', N'Forward', 38, 18, N'Spain', 0),
(N'Jorge', N'de Frutos', '1997-02-20', N'Forward', 38, 19, N'Spain', 0),
(N'Adri?n', N'Embarba', '1992-05-07', N'Forward', 38, 11, N'Spain', 0),
(N'Sergio', N'Camello', '2001-02-10', N'Forward', 38, 14, N'Spain', 0),
(N'Ra?l', N'de Tom?s', '1994-10-17', N'Forward', 38, 22, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Juan', N'Soriano', '1997-08-31', N'Goalkeeper', 39, 13, N'Spain', 0),
(N'Marko', N'Dmitrovi?', '1992-01-24', N'Goalkeeper', 39, 1, N'Serbia', 0),
(N'Matija', N'Nastasi?', '1993-03-28', N'Defender', 39, 22, N'Serbia', 0),
(N'Sergio', N'Gonz?lez', '1992-04-20', N'Defender', 39, 6, N'Spain', 0),
(N'Jorge', N'S?enz', '1996-11-17', N'Defender', 39, 4, N'Spain', 0),
(N'Enric', N'Franquesa', '1997-02-26', N'Defender', 39, 15, N'Spain', 0),
(N'Valentin', N'Rosier', '1996-06-08', N'Defender', 39, 2, N'France', 0),
(N'Javi', N'Hern?ndez', '1998-05-02', N'Defender', 39, 20, N'Spain', 0),
(N'Jackson', N'Porozo', '2000-08-04', N'Defender', 39, 3, N'Ecuador', 0),
(N'Yvan', N'Neyou', '1997-01-03', N'Midfielder', 39, 17, N'Cameroon', 0),
(N'Seydouba', N'Ciss?', '2001-02-10', N'Midfielder', 39, 18, N'Guinea', 0),
(N'Renato', N'Tapia', '1995-07-28', N'Midfielder', 39, 5, N'Peru', 0),
(N'Darko', N'Bra?anac', '1992-02-12', N'Midfielder', 39, 14, N'Serbia', 0),
(N'Roberto', N'L?pez', '2000-04-24', N'Midfielder', 39, 10, N'Spain', 0),
(N'Oscar', N'Rodr?guez', '1998-06-28', N'Midfielder', 39, 7, N'Spain', 0),
(N'Munir', N'El Haddadi', '1995-09-01', N'Forward', 39, 23, N'Morocco', 0),
(N'S?bastien', N'Haller', '1994-06-22', N'Forward', 39, 11, N'Ivory Coast', 0),
(N'Miguel', N'de la Fuente', '1999-09-03', N'Forward', 39, 9, N'Spain', 0),
(N'Juan', N'Cruz', '2000-04-25', N'Forward', 39, 19, N'Spain', 0),
(N'Dani', N'Raba', '1995-10-29', N'Forward', 39, 12, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Karl', N'Hein', '2002-04-13', N'Goalkeeper', 40, 13, N'Estonia', 0),
(N'Andr?', N'Ferreira', '1996-05-29', N'Goalkeeper', 40, 1, N'Portugal', 0),
(N'Eray', N'C?mert', '1998-02-04', N'Defender', 40, 15, N'Switzerland', 0),
(N'Javi', N'S?nchez', '1997-03-14', N'Defender', 40, 5, N'Spain', 0),
(N'David', N'Torres', '2003-03-05', N'Defender', 40, 3, N'Spain', 0),
(N'Cenk', N'?zkacar', '2000-10-06', N'Defender', 40, 6, N'Turkey', 0),
(N'Lucas', N'Rosa', '2000-04-03', N'Defender', 40, 22, N'Brazil', 0),
(N'Luis', N'P?rez', '1995-02-04', N'Defender', 40, 2, N'Spain', 0),
(N'Tiago', N'Puras', '2003-04-10', N'Defender', 40, 12, N'Portugal', 0),
(N'Stanko', N'Juri?', '1996-08-16', N'Midfielder', 40, 20, N'Croatia', 0),
(N'Kike', N'P?rez', '1997-02-14', N'Midfielder', 40, 4, N'Spain', 0),
(N'Mario', N'Mart?n', '2004-03-05', N'Midfielder', 40, 8, N'Spain', 0),
(N'Selim', N'Amallah', '1996-11-15', N'Midfielder', 40, 21, N'Morocco', 0),
(N'Anuar', N'Tuhami', '1995-01-15', N'Midfielder', 40, 25, N'Morocco', 0),
(N'Victor', N'Meseguer', '1999-06-09', N'Midfielder', 40, 16, N'Spain', 0),
(N'Ra?l', N'Moro', '2002-12-05', N'Forward', 40, 11, N'Spain', 0),
(N'Juanmi', N'Latasa', '2001-03-23', N'Forward', 40, 9, N'Spain', 0),
(N'Mamadou', N'Sylla', '1994-03-20', N'Forward', 40, 7, N'Senegal', 0),
(N'Kenedy', N'Nunes', '1996-02-08', N'Forward', 40, 24, N'Brazil', 0),
(N'Iv?n', N'S?nchez', '1992-09-23', N'Forward', 40, 10, N'Spain', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Joan', N'Garc?a', '2001-05-04', N'Goalkeeper', 41, 1, N'Spain', 0),
(N'Fernando', N'Pacheco', '1992-05-18', N'Goalkeeper', 41, 13, N'Spain', 0),
(N'Marash', N'Kumbulla', '2000-02-08', N'Defender', 41, 4, N'Albania', 0),
(N'Leandro', N'Cabrera', '1991-06-17', N'Defender', 41, 6, N'Uruguay', 0),
(N'Fernando', N'Calero', '1995-09-14', N'Defender', 41, 5, N'Spain', 0),
(N'Omar', N'El Hilali', '2003-09-12', N'Defender', 41, 23, N'Morocco', 0),
(N'Carlos', N'Romero', '2001-10-29', N'Defender', 41, 14, N'Spain', 0),
(N'Brian', N'Oliv?n', '1994-04-01', N'Defender', 3, 41, N'Spain', 0),
(N'?lvaro', N'Tejero', '1996-07-20', N'Defender', 41, 12, N'Spain', 0),
(N'Alex', N'Kr?l', '1998-05-19', N'Midfielder', 41, 20, N'Czech Republic', 0),
(N'Jos?', N'Gragera', '2000-05-14', N'Midfielder', 41, 15, N'Spain', 0),
(N'Pol', N'Lozano', '1999-10-06', N'Midfielder', 41, 10, N'Spain', 0),
(N'Edu', N'Exp?sito', '1996-08-01', N'Midfielder', 41, 8, N'Spain', 0),
(N'?lvaro', N'Aguado', '1996-05-01', N'Midfielder', 41, 18, N'Spain', 0),
(N'Jofre', N'Carreras', '2001-06-17', N'Forward', 41, 17, N'Spain', 0),
(N'Naci', N'?n?var', '2003-06-13', N'Forward', 41, 24, N'Netherlands', 0),
(N'Irvin', N'Cardona', '1997-08-08', N'Forward', 41, 7, N'France', 0),
(N'Alejo', N'V?liz', '2003-09-19', N'Forward', 41, 9, N'Argentina', 0),
(N'Walid', N'Cheddira', '1998-01-22', N'Forward', 41, 11, N'Morocco', 0),
(N'Pere', N'Milla', '1992-09-23', N'Forward', 41, 19, N'Spain', 0);
























INSERT INTO Team (Name, City, Champ_ID, FoundedYear, ShortName)
VALUES 
(N'Inter Milan', N'Milan', 3, 1908, N'INT'),
(N'Juventus', N'Turin', 3, 1897, N'JUV'),
(N'AC Milan', N'Milan', 3, 1899, N'ACM'),
(N'SSC Napoli', N'Naples', 3, 1926, N'NAP'),
(N'AS Roma', N'Rome', 3, 1927, N'ROM'),
(N'SS Lazio', N'Rome', 3, 1900, N'LAZ'),
(N'Atalanta BC', N'Bergamo', 3, 1907, N'ATA'),
(N'ACF Fiorentina', N'Florence', 3, 1926, N'FIO'),
(N'Bologna FC', N'Bologna', 3, 1909, N'BOL'),
(N'Torino FC', N'Turin', 3, 1906, N'TOR'),
(N'Udinese Calcio', N'Udine', 3, 1896, N'UDI'),
(N'Genoa CFC', N'Genoa', 3, 1893, N'GEN'),
(N'Parma Calcio', N'Parma', 3, 1913, N'PAR'),
(N'Hellas Verona', N'Verona', 3, 1903, N'VER'),
(N'Como 1907', N'Como', 3, 1907, N'COM'),
(N'Cagliari Calcio', N'Cagliari', 3, 1920, N'CAG'),
(N'AC Monza', N'Monza', 3, 1912, N'MON'),
(N'US Lecce', N'Lecce', 3, 1908, N'LEC'),
(N'Empoli FC', N'Empoli', 3, 1920, N'EMP'),
(N'Venezia FC', N'Venice', 3, 1907, N'VEN');


INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Yann', N'Sommer', '1988-12-17', N'Goalkeeper', 42, 1, N'Switzerland', 0),
(N'Raffaele', N'Di Gennaro', '1993-10-03', N'Goalkeeper', 42, 12, N'Italy', 0),

-- Захисники
(N'Alessandro', N'Bastoni', '1999-04-13', N'Defender', 42, 95, N'Italy', 0),
(N'Benjamin', N'Pavard', '1996-03-28', N'Defender', 42, 28, N'France', 0),
(N'Francesco', N'Acerbi', '1988-02-10', N'Defender', 42, 15, N'Italy', 0),
(N'Stefan', N'de Vrij', '1992-02-05', N'Defender', 42, 6, N'Netherlands', 0),
(N'Yann', N'Bisseck', '2000-11-29', N'Defender', 42, 31, N'Germany', 0),
(N'Federico', N'Dimarco', '1997-11-10', N'Defender', 42, 32, N'Italy', 0),
(N'Denzel', N'Dumfries', '1996-04-18', N'Defender', 42, 2, N'Netherlands', 0),
(N'Matteo', N'Darmian', '1989-12-02', N'Defender', 42, 36, N'Italy', 0),

(N'Nicol?', N'Barella', '1997-02-07', N'Midfielder', 42, 23, N'Italy', 0),
(N'Hakan', N'?alhano?lu', '1994-02-08', N'Midfielder', 42, 20, N'Turkey', 0),
(N'Henrikh', N'Mkhitaryan', '1989-01-21', N'Midfielder', 42, 22, N'Armenia', 0),
(N'Davide', N'Frattesi', '1999-09-22', N'Midfielder', 42, 16, N'Italy', 0),
(N'Piotr', N'Zieli?ski', '1994-05-20', N'Midfielder', 42, 7, N'Poland', 0),
(N'Kristjan', N'Asllani', '2002-03-09', N'Midfielder', 42, 21, N'Albania', 0),

(N'Lautaro', N'Mart?nez', '1997-08-22', N'Forward', 42, 10, N'Argentina', 0),
(N'Marcus', N'Thuram', '1997-08-06', N'Forward', 42, 9, N'France', 0),
(N'Mehdi', N'Taremi', '1992-07-18', N'Forward', 42, 99, N'Iran', 0),
(N'Marko', N'Arnautovi?', '1989-04-19', N'Forward', 42, 8, N'Austria', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
-- Воротарі
(N'Michele', N'Di Gregorio', '1997-07-27', N'Goalkeeper', 43, 29, N'Italy', 0),
(N'Mattia', N'Perin', '1992-11-10', N'Goalkeeper', 43, 1, N'Italy', 0),

-- Захисники
(N'Bremer', N'Silva', '1997-03-18', N'Defender', 43, 3, N'Brazil', 0),
(N'Federico', N'Gatti', '1998-06-24', N'Defender', 43, 4, N'Italy', 0),
(N'Pierre', N'Kalulu', '2000-06-05', N'Defender', 43, 15, N'France', 0),
(N'Nicol?', N'Savona', '2003-03-19', N'Defender', 43, 37, N'Italy', 0),
(N'Andrea', N'Cambiaso', '2000-02-20', N'Defender', 43, 27, N'Italy', 0),
(N'Juan', N'Cabal', '2001-01-08', N'Defender', 43, 32, N'Colombia', 0),
(N'Jonas', N'Rouhi', '2004-01-07', N'Defender', 43, 40, N'Sweden', 0),

-- Півзахисники
(N'Manuel', N'Locatelli', '1998-01-08', N'Midfielder', 43, 5, N'Italy', 0),
(N'Douglas', N'Luiz', '1998-05-09', N'Midfielder', 43, 26, N'Brazil', 0),
(N'Kh?phren', N'Thuram', '2001-03-26', N'Midfielder', 43, 19, N'France', 0),
(N'Teun', N'Koopmeiners', '1998-02-28', N'Midfielder', 43, 8, N'Netherlands', 0),
(N'Weston', N'McKennie', '1998-08-28', N'Midfielder', 43, 16, N'USA', 0),
(N'Nicol?', N'Fagioli', '2001-02-12', N'Midfielder', 43, 21, N'Italy', 0),

-- Нападники
(N'Kenan', N'Y?ld?z', '2005-05-04', N'Forward', 43, 10, N'Turkey', 0),
(N'Du?an', N'Vlahovi?', '2000-01-28', N'Forward', 43, 9, N'Serbia', 0),
(N'Francisco', N'Concei??o', '2002-12-14', N'Forward', 43, 7, N'Portugal', 0),
(N'Nico', N'Gonz?lez', '1998-04-06', N'Forward', 43, 11, N'Argentina', 0),
(N'Timothy', N'Weah', '2000-02-22', N'Forward', 43, 22, N'USA', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Mike', N'Maignan', '1995-07-03', N'Goalkeeper', 44, 16, N'France', 0),
(N'Marco', N'Sportiello', '1992-05-10', N'Goalkeeper', 44, 57, N'Italy', 0),
(N'Theo', N'Hern?ndez', '1997-10-06', N'Defender', 44, 19, N'France', 0),
(N'Fikayo', N'Tomori', '1997-12-19', N'Defender', 44, 23, N'England', 0),
(N'Strahinja', N'Pavlovi?', '2001-05-24', N'Defender', 44, 31, N'Serbia', 0),
(N'Malick', N'Thiaw', '2001-08-08', N'Defender', 44, 28, N'Germany', 0),
(N'Matteo', N'Gabbia', '1999-10-21', N'Defender', 44, 46, N'Italy', 0),
(N'Emerson', N'Royal', '1999-01-14', N'Defender', 44, 22, N'Brazil', 0),
(N'Davide', N'Calabria', '1996-12-06', N'Defender', 44, 2, N'Italy', 0),
(N'Tijjani', N'Reijnders', '1998-07-29', N'Midfielder', 44, 14, N'Netherlands', 0),
(N'Youssouf', N'Fofana', '1999-01-10', N'Midfielder', 44, 29, N'France', 0),
(N'Ruben', N'Loftus-Cheek', '1996-01-23', N'Midfielder', 44, 8, N'England', 0),
(N'Isma?l', N'Bennacer', '1997-12-01', N'Midfielder', 44, 4, N'Algeria', 0),
(N'Yunus', N'Musah', '2002-11-29', N'Midfielder', 44, 80, N'USA', 0),
(N'Christian', N'Pulisic', '1998-09-18', N'Forward', 44, 11, N'USA', 0),
(N'Rafael', N'Le?o', '1999-06-10', N'Forward', 44, 10, N'Portugal', 0),
(N'Alvaro', N'Morata', '1992-10-23', N'Forward', 44, 7, N'Spain', 0),
(N'Samuel', N'Chukwueze', '1999-05-22', N'Forward', 44, 21, N'Nigeria', 0),
(N'Noah', N'Okafor', '2000-05-24', N'Forward', 44, 17, N'Switzerland', 0),
(N'Tammy', N'Abraham', '1997-10-02', N'Forward', 44, 90, N'England', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Alex', N'Meret', '1997-03-22', N'Goalkeeper', 45, 1, N'Italy', 0),
(N'Elia', N'Caprile', '2001-08-25', N'Goalkeeper', 45, 25, N'Italy', 0),
(N'Alessandro', N'Buongiorno', '1999-06-06', N'Defender', 45, 4, N'Italy', 0),
(N'Amir', N'Rrahmani', '1994-02-24', N'Defender', 45, 13, N'Kosovo', 0),
(N'Kalidou', N'Koulibaly', '1991-06-20', N'Defender', 45, 26, N'Senegal', 0),
(N'Giovanni', N'Di Lorenzo', '1993-08-04', N'Defender', 45, 22, N'Italy', 0),
(N'Math?as', N'Olivera', '1997-10-31', N'Defender', 45, 17, N'Uruguay', 0),
(N'Leonardo', N'Spinazzola', '1993-03-25', N'Defender', 45, 37, N'Italy', 0),
(N'Rafa', N'Mar?n', '2002-05-19', N'Defender', 45, 5, N'Spain', 0),
(N'Stanislav', N'Lobotka', '1994-11-25', N'Midfielder', 45, 68, N'Slovakia', 0),
(N'Andr?-Frank', N'Zambo Anguissa', '1995-11-16', N'Midfielder', 45, 99, N'Cameroon', 0),
(N'Billy', N'Gilmour', '2001-06-11', N'Midfielder', 45, 8, N'Scotland', 0),
(N'Scott', N'McTominay', '1996-12-08', N'Midfielder', 45, 7, N'Scotland', 0),
(N'Michael', N'Folorunsho', '1998-02-07', N'Midfielder', 45, 90, N'Italy', 0),
(N'Khvicha', N'Kvaratskhelia', '2001-02-12', N'Forward', 45, 77, N'Georgia', 0),
(N'Romelu', N'Lukaku', '1993-05-13', N'Forward', 45, 11, N'Belgium', 0),
(N'Matteo', N'Politano', '1993-08-03', N'Forward', 45, 21, N'Italy', 0),
(N'David', N'Neres', '1997-03-03', N'Forward', 45, 97, N'Brazil', 0),
(N'Giacomo', N'Raspadori', '2000-02-18', N'Forward', 45, 81, N'Italy', 0),
(N'Giovanni', N'Simeone', '1995-07-05', N'Forward', 45, 18, N'Argentina', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Mile', N'Svilar', '1999-08-27', N'Goalkeeper', 46, 99, N'Serbia', 0),
(N'Mathew', N'Ryan', '1992-04-08', N'Goalkeeper', 46, 89, N'Australia', 0),
(N'Gianluca', N'Mancini', '1996-04-17', N'Defender', 46, 23, N'Italy', 0),
(N'Evan', N'Ndicka', '1999-08-20', N'Defender', 46, 5, N'Ivory Coast', 0),
(N'Mario', N'Hermoso', '1995-06-18', N'Defender', 46, 22, N'Spain', 0),
(N'Mats', N'Hummels', '1988-12-16', N'Defender', 46, 15, N'Germany', 0),
(N'Angeli?o', N'Tasende', '1997-01-04', N'Defender', 46, 3, N'Spain', 0),
(N'Zeki', N'?elik', '1997-02-17', N'Defender', 46, 19, N'Turkey', 0),
(N'Saud', N'Abdulhamid', '1999-07-18', N'Defender', 46, 12, N'Saudi Arabia', 0),
(N'Bryan', N'Cristante', '1995-03-03', N'Midfielder', 46, 4, N'Italy', 0),
(N'Leandro', N'Paredes', '1994-06-29', N'Midfielder', 46, 16, N'Argentina', 0),
(N'Lorenzo', N'Pellegrini', '1996-06-19', N'Midfielder', 46, 7, N'Italy', 0),
(N'Manu', N'Kon?', '2001-05-17', N'Midfielder', 46, 17, N'France', 0),
(N'Enzo', N'Le F?e', '2000-02-03', N'Midfielder', 46, 28, N'France', 0),
(N'Tommaso', N'Baldanzi', '2003-03-23', N'Midfielder', 46, 35, N'Italy', 0),
(N'Paulo', N'Dybala', '1993-11-15', N'Forward', 46, 21, N'Argentina', 0),
(N'Artem', N'Dovbyk', '1997-06-21', N'Forward', 46, 11, N'Ukraine', 0),
(N'Mat?as', N'Soul?', '2003-04-15', N'Forward', 46, 18, N'Argentina', 0),
(N'Stephan', N'El Shaarawy', '1992-10-27', N'Forward', 46, 92, N'Italy', 0),
(N'Alexis', N'Saelemaekers', '1999-06-27', N'Forward', 46, 56, N'Belgium', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Ivan', N'Provedel', '1994-03-17', N'Goalkeeper', 47, 94, N'Italy', 0),
(N'Christos', N'Mandas', '2001-09-17', N'Goalkeeper', 47, 35, N'Greece', 0),
(N'Alessio', N'Romagnoli', '1995-01-12', N'Defender', 47, 13, N'Italy', 0),
(N'Mario', N'Gila', '2000-08-29', N'Defender', 47, 34, N'Spain', 0),
(N'Samuel', N'Gigot', '1993-10-12', N'Defender', 47, 2, N'France', 0),
(N'Patric', N'Gabarr?n', '1993-04-17', N'Defender', 47, 4, N'Spain', 0),
(N'Nuno', N'Tavares', '2000-01-26', N'Defender', 47, 30, N'Portugal', 0),
(N'Luca', N'Pellegrini', '1999-03-07', N'Defender', 47, 3, N'Italy', 0),
(N'Manuel', N'Lazzari', '1993-11-29', N'Defender', 47, 29, N'Italy', 0),
(N'Adam', N'Maru?i?', '1992-10-17', N'Defender', 47, 77, N'Montenegro', 0),
(N'Nicol?', N'Rovella', '2001-12-04', N'Midfielder', 47, 6, N'Italy', 0),
(N'Matteo', N'Guendouzi', '1999-04-14', N'Midfielder', 47, 8, N'France', 0),
(N'Mat?as', N'Vecino', '1991-08-24', N'Midfielder', 47, 5, N'Uruguay', 0),
(N'Gaetano', N'Castrovilli', '1997-02-17', N'Midfielder', 47, 22, N'Italy', 0),
(N'Fisayo', N'Dele-Bashiru', '2001-02-06', N'Midfielder', 47, 7, N'Nigeria', 0),
(N'Mattia', N'Zaccagni', '1995-06-16', N'Forward', 47, 10, N'Italy', 0),
(N'Taty', N'Castellanos', '1998-10-03', N'Forward', 47, 11, N'Argentina', 0),
(N'Boulaye', N'Dia', '1996-11-16', N'Forward', 47, 19, N'Senegal', 0),
(N'Gustav', N'Isaksen', '2001-04-19', N'Forward', 47, 18, N'Denmark', 0),
(N'Loum', N'Tchaouna', '2003-09-08', N'Forward', 47, 20, N'France', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Marco', N'Carnesecchi', '2000-07-01', N'Goalkeeper', 48, 29, N'Italy', 0),
(N'Rui', N'Patr?cio', '1988-02-15', N'Goalkeeper', 48, 28, N'Portugal', 0),
(N'Giorgio', N'Scalvini', '2003-12-11', N'Defender', 48, 42, N'Italy', 0),
(N'Isak', N'Hien', '1999-01-13', N'Defender', 48, 4, N'Sweden', 0),
(N'Berat', N'Djimsiti', '1993-02-19', N'Defender', 48, 19, N'Albania', 0),
(N'Sead', N'Kola?inac', '1993-06-20', N'Defender', 48, 23, N'Bosnia', 0),
(N'Odilon', N'Kossounou', '2001-01-04', N'Defender', 48, 5, N'Ivory Coast', 0),
(N'Ben', N'Godfrey', '1998-01-15', N'Defender', 48, 15, N'England', 0),
(N'Davide', N'Zappacosta', '1992-06-11', N'Midfielder', 48, 77, N'Italy', 0),
(N'Raoul', N'Bellanova', '2000-05-17', N'Midfielder', 48, 16, N'Italy', 0),
(N'Matteo', N'Ruggeri', '2002-07-11', N'Midfielder', 48, 22, N'Italy', 0),
(N'?derson', N'dos Santos', '1999-07-07', N'Midfielder', 48, 13, N'Brazil', 0),
(N'Marten', N'de Roon', '1991-03-29', N'Midfielder', 48, 15, N'Netherlands', 0),
(N'Mario', N'Pa?ali?', '1995-02-09', N'Midfielder', 48, 8, N'Croatia', 0),
(N'Lazar', N'Samard?i?', '2002-02-24', N'Midfielder', 48, 24, N'Serbia', 0),
(N'Charles', N'De Ketelaere', '2001-03-10', N'Forward', 48, 17, N'Belgium', 0),
(N'Ademola', N'Lookman', '1997-10-20', N'Forward', 48, 11, N'Nigeria', 0),
(N'Mateo', N'Retegui', '1999-04-29', N'Forward', 48, 32, N'Italy', 0),
(N'Gianluca', N'Scamacca', '1999-01-01', N'Forward', 48, 9, N'Italy', 0),
(N'Nicol?', N'Zaniolo', '1999-07-02', N'Forward', 48, 10, N'Italy', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'David', N'De Gea', '1990-11-07', N'Goalkeeper', 49, 43, N'Spain', 0),
(N'Pietro', N'Terracciano', '1990-03-08', N'Goalkeeper', 49, 1, N'Italy', 0),
(N'Lucas', N'Mart?nez Quarta', '1996-05-10', N'Defender', 49, 28, N'Argentina', 0),
(N'Luca', N'Ranieri', '1999-04-23', N'Defender', 49, 15, N'Italy', 0),
(N'Marin', N'Pongra?i?', '1997-09-11', N'Defender', 49, 5, N'Croatia', 0),
(N'Pietro', N'Comuzzo', '2005-02-20', N'Defender', 49, 15, N'Italy', 0),
(N'Cristiano', N'Biraghi', '1992-09-01', N'Defender', 49, 3, N'Italy', 0),
(N'Robin', N'Gosens', '1994-07-05', N'Defender', 49, 6, N'Germany', 0),
(N'Dod?', N'Domilson', '1998-11-17', N'Defender', 49, 2, N'Brazil', 0),
(N'Michael', N'Kayode', '2004-07-10', N'Defender', 49, 33, N'Italy', 0),
(N'Yacine', N'Adli', '2000-07-29', N'Midfielder', 49, 29, N'France', 0),
(N'Danilo', N'Cataldi', '1994-08-06', N'Midfielder', 49, 32, N'Italy', 0),
(N'Edoardo', N'Bove', '2002-05-16', N'Midfielder', 49, 4, N'Italy', 0),
(N'Rolando', N'Mandragora', '1997-06-29', N'Midfielder', 49, 8, N'Italy', 0),
(N'Amir', N'Richardson', '2002-01-24', N'Midfielder', 49, 24, N'Morocco', 0),
(N'Albert', N'Gu?mundsson', '1997-06-15', N'Forward', 49, 10, N'Iceland', 0),
(N'Andrea', N'Colpani', '1999-05-11', N'Forward', 49, 23, N'Italy', 0),
(N'Riccardo', N'Sottil', '1999-06-03', N'Forward', 49, 7, N'Italy', 0),
(N'Moise', N'Kean', '2000-02-28', N'Forward', 49, 20, N'Italy', 0),
(N'Christian', N'Kouam?', '1997-12-06', N'Forward', 49, 9, N'Ivory Coast', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Lukasz', N'Skorupski', '1991-05-05', N'Goalkeeper', 50, 28, N'Poland', 0),
(N'Federico', N'Ravaglia', '1999-11-11', N'Goalkeeper', 50, 1, N'Italy', 0),
(N'Sam', N'Beukema', '1998-11-17', N'Defender', 50, 31, N'Netherlands', 0),
(N'Jhon', N'Lucum?', '1998-06-26', N'Defender', 50, 26, N'Colombia', 0),
(N'Martin', N'Erli?', '1998-01-24', N'Defender', 50, 5, N'Croatia', 0),
(N'Nicol?', N'Casale', '1998-02-14', N'Defender', 50, 15, N'Italy', 0),
(N'Charalampos', N'Lykogiannis', '1993-10-22', N'Defender', 50, 22, N'Greece', 0),
(N'Juan', N'Miranda', '2000-01-19', N'Defender', 50, 33, N'Spain', 0),
(N'Stefan', N'Posch', '1997-05-14', N'Defender', 50, 3, N'Austria', 0),
(N'Emil', N'Holm', '2000-05-13', N'Defender', 50, 2, N'Sweden', 0),
(N'Remo', N'Freuler', '1992-04-15', N'Midfielder', 50, 8, N'Switzerland', 0),
(N'Michel', N'Aebischer', '1997-01-06', N'Midfielder', 50, 20, N'Switzerland', 0),
(N'Oussama', N'El Azzouzi', '2001-05-29', N'Midfielder', 50, 17, N'Morocco', 0),
(N'Giovanni', N'Fabbian', '2003-01-14', N'Midfielder', 50, 80, N'Italy', 0),
(N'Nikola', N'Moro', '1998-03-12', N'Midfielder', 50, 6, N'Croatia', 0),
(N'Tommaso', N'Pobega', '1999-07-15', N'Midfielder', 50, 18, N'Italy', 0),
(N'Riccardo', N'Orsolini', '1997-01-24', N'Forward', 50, 7, N'Italy', 0),
(N'Dan', N'Ndoye', '2000-10-25', N'Forward', 50, 11, N'Switzerland', 0),
(N'Santiago', N'Castro', '2004-09-18', N'Forward', 50, 9, N'Argentina', 0),
(N'Thijs', N'Dallinga', '2000-08-03', N'Forward', 50, 24, N'Netherlands', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Vanja', N'Milinkovi?-Savi?', '1997-02-20', N'Goalkeeper', 51, 32, N'Serbia', 0),
(N'Alberto', N'Paleari', '1992-08-29', N'Goalkeeper', 51, 1, N'Italy', 0),
(N'Saul', N'Coco', '1999-02-09', N'Defender', 51, 23, N'Equatorial Guinea', 0),
(N'Adam', N'Masina', '1994-01-02', N'Defender', 51, 5, N'Morocco', 0),
(N'Sebastian', N'Walukiewicz', '2000-04-05', N'Defender', 51, 4, N'Poland', 0),
(N'Guillermo', N'Marip?n', '1994-05-04', N'Defender', 51, 13, N'Chile', 0),
(N'Perr', N'Schuurs', '1999-11-26', N'Defender', 51, 3, N'Netherlands', 0),
(N'M?rgim', N'Vojvoda', '1995-02-01', N'Defender', 51, 27, N'Kosovo', 0),
(N'Borna', N'Sosa', '1998-01-21', N'Defender', 51, 24, N'Croatia', 0),
(N'Valentino', N'Lazaro', '1996-03-24', N'Defender', 51, 20, N'Austria', 0),
(N'Marcus', N'Pedersen', '2000-07-16', N'Defender', 51, 16, N'Norway', 0),
(N'Samuele', N'Ricci', '2001-08-21', N'Midfielder', 51, 28, N'Italy', 0),
(N'Ivan', N'Ili?', '2001-03-17', N'Midfielder', 51, 8, N'Serbia', 0),
(N'Karol', N'Linetty', '1995-02-02', N'Midfielder', 51, 77, N'Poland', 0),
(N'Adrien', N'Tam?ze', '1994-02-04', N'Midfielder', 51, 61, N'France', 0),
(N'Gvidas', N'Gineitis', '2004-04-15', N'Midfielder', 51, 66, N'Lithuania', 0),
(N'Nikola', N'Vla?i?', '1997-10-04', N'Forward', 51, 10, N'Croatia', 0),
(N'Duv?n', N'Zapata', '1991-04-01', N'Forward', 51, 91, N'Colombia', 0),
(N'Ch?', N'Adams', '1996-07-13', N'Forward', 51, 18, N'Scotland', 0),
(N'Antonio', N'Sanabria', '1996-03-04', N'Forward', 51, 9, N'Paraguay', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Maduka', N'Okoye', '1999-08-28', N'Goalkeeper', 52, 40, N'Nigeria', 0),
(N'Daniele', N'Padelli', '1985-10-25', N'Goalkeeper', 52, 93, N'Italy', 0),
(N'Jaka', N'Bijol', '1999-02-05', N'Defender', 52, 29, N'Slovenia', 0),
(N'Lautaro', N'Giannetti', '1993-11-13', N'Defender', 52, 19, N'Argentina', 0),
(N'Christian', N'Kabasele', '1991-02-24', N'Defender', 52, 27, N'Belgium', 0),
(N'Thomas', N'Kristensen', '2002-01-17', N'Defender', 52, 31, N'Denmark', 0),
(N'Hassane', N'Kamara', '1994-03-05', N'Defender', 52, 11, N'Ivory Coast', 0),
(N'Kingsley', N'Ehizibue', '1995-05-25', N'Defender', 52, 19, N'Netherlands', 0),
(N'Enzo', N'Ebosse', '1999-03-11', N'Defender', 52, 23, N'Cameroon', 0),
(N'Sandi', N'Lovri?', '1998-03-28', N'Midfielder', 52, 4, N'Slovenia', 0),
(N'Jesper', N'Karlstr?m', '1995-06-21', N'Midfielder', 52, 25, N'Sweden', 0),
(N'Martin', N'Payero', '1998-09-11', N'Midfielder', 52, 32, N'Argentina', 0),
(N'Oier', N'Zarraga', '1999-01-04', N'Midfielder', 52, 6, N'Spain', 0),
(N'Jurgen', N'Ekkelenkamp', '2000-04-05', N'Midfielder', 52, 32, N'Netherlands', 0),
(N'Jordan', N'Zemura', '1999-11-14', N'Midfielder', 52, 33, N'Zimbabwe', 0),
(N'Florian', N'Thauvin', '1993-01-26', N'Forward', 52, 10, N'France', 0),
(N'Alexis', N'S?nchez', '1988-12-19', N'Forward', 52, 7, N'Chile', 0),
(N'Lorenzo', N'Lucca', '2000-09-10', N'Forward', 52, 17, N'Italy', 0),
(N'Keinan', N'Davis', '1998-02-13', N'Forward', 52, 9, N'England', 0),
(N'Brenner', N'Souza', '2000-01-16', N'Forward', 52, 22, N'Brazil', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Pierluigi', N'Gollini', '1995-03-18', N'Goalkeeper', 53, 95, N'Italy', 0),
(N'Nicola', N'Leali', '1993-02-17', N'Goalkeeper', 53, 1, N'Italy', 0),
(N'Koni', N'De Winter', '2002-06-12', N'Defender', 53, 4, N'Belgium', 0),
(N'Mattia', N'Bani', '1993-12-10', N'Defender', 53, 13, N'Italy', 0),
(N'Johan', N'V?squez', '1998-10-22', N'Defender', 53, 22, N'Mexico', 0),
(N'Alan', N'Matturro', '2004-10-11', N'Defender', 53, 33, N'Uruguay', 0),
(N'Alessandro', N'Vogliacco', '1998-09-14', N'Defender', 53, 14, N'Italy', 0),
(N'Aar?n', N'Mart?n', '1997-04-22', N'Defender', 53, 3, N'Spain', 0),
(N'Stefano', N'Sabatelli', '2003-08-12', N'Defender', 53, 15, N'Italy', 0),
(N'Morten', N'Frendrup', '2001-04-07', N'Midfielder', 53, 32, N'Denmark', 0),
(N'Milan', N'Badelj', '1989-02-25', N'Midfielder', 53, 47, N'Croatia', 0),
(N'Ruslan', N'Malinovskyi', '1993-05-04', N'Midfielder', 53, 17, N'Ukraine', 0),
(N'Miretti', N'Fabio', '2003-08-03', N'Midfielder', 53, 23, N'Italy', 0),
(N'Junior', N'Messias', '1991-05-13', N'Midfielder', 53, 10, N'Brazil', 0),
(N'Morten', N'Thorsby', '1996-05-05', N'Midfielder', 53, 2, N'Norway', 0),
(N'Brooke', N'Norton-Cuffy', '2004-01-12', N'Midfielder', 53, 15, N'England', 0),
(N'Andrea', N'Pinamonti', '1999-05-19', N'Forward', 53, 19, N'Italy', 0),
(N'Vitor', N'Vitinha', '2000-03-15', N'Forward', 53, 9, N'Portugal', 0),
(N'Caleb', N'Ekuban', '1994-03-23', N'Forward', 53, 18, N'Ghana', 0),
(N'Mario', N'Balotelli', '1990-08-12', N'Forward', 53, 45, N'Italy', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Zion', N'Suzuki', '2002-08-21', N'Goalkeeper', 54, 1, N'Japan', 0),
(N'Leandro', N'Chichizola', '1990-03-27', N'Goalkeeper', 54, 40, N'Argentina', 0),
(N'Botond', N'Balogh', '2002-06-06', N'Defender', 54, 4, N'Hungary', 0),
(N'Yordan', N'Osorio', '1994-05-10', N'Defender', 54, 3, N'Venezuela', 0),
(N'Alessandro', N'Circati', '2003-10-10', N'Defender', 54, 39, N'Australia', 0),
(N'Enrico', N'Delprato', '1999-11-10', N'Defender', 54, 15, N'Italy', 0),
(N'Emanuele', N'Valeri', '1998-12-07', N'Defender', 54, 14, N'Italy', 0),
(N'Woyo', N'Coulibaly', '1999-05-26', N'Defender', 54, 26, N'France', 0),
(N'Giovanni', N'Leoni', '2006-12-21', N'Defender', 54, 46, N'Italy', 0),
(N'Nahuel', N'Est?vez', '1995-11-14', N'Midfielder', 54, 8, N'Argentina', 0),
(N'Adri?n', N'Bernab?', '2001-05-26', N'Midfielder', 54, 10, N'Spain', 0),
(N'Simon', N'Sohm', '2001-04-11', N'Midfielder', 54, 19, N'Switzerland', 0),
(N'Hernani', N'Azevedo', '1994-03-27', N'Midfielder', 54, 27, N'Brazil', 0),
(N'Mandela', N'Keita', '2002-05-10', N'Midfielder', 54, 16, N'Belgium', 0),
(N'Dennis', N'Man', '1998-08-26', N'Forward', 54, 98, N'Romania', 0),
(N'Valentin', N'Mih?il?', '2000-02-02', N'Forward', 54, 28, N'Romania', 0),
(N'Ange-Yoan', N'Bonny', '2003-10-25', N'Forward', 54, 13, N'France', 0),
(N'Pontus', N'Almqvist', '1999-07-10', N'Forward', 54, 11, N'Sweden', 0),
(N'Matteo', N'Cancellieri', '2002-02-12', N'Forward', 54, 22, N'Italy', 0),
(N'Gabriel', N'Charpentier', '1999-05-17', N'Forward', 54, 9, N'Congo', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Lorenzo', N'Montip?', '1996-02-20', N'Goalkeeper', 55, 1, N'Italy', 0),
(N'Simone', N'Perilli', '1995-01-07', N'Goalkeeper', 55, 22, N'Italy', 0),
(N'Pawel', N'Dawidowicz', '1995-05-20', N'Defender', 55, 27, N'Poland', 0),
(N'Diego', N'Coppola', '2003-12-28', N'Defender', 55, 42, N'Italy', 0),
(N'Giangiacomo', N'Magnani', '1995-10-04', N'Defender', 55, 23, N'Italy', 0),
(N'Flavius', N'Daniliuc', '2001-04-27', N'Defender', 55, 5, N'Austria', 0),
(N'Daniele', N'Ghilardi', '2003-01-06', N'Defender', 55, 15, N'Italy', 0),
(N'Jackson', N'Tchatchoua', '2001-09-14', N'Defender', 55, 38, N'Belgium', 0),
(N'Domagoj', N'Bradari?', '1999-12-10', N'Defender', 55, 12, N'Croatia', 0),
(N'Martin', N'Frese', '1998-01-04', N'Defender', 55, 3, N'Denmark', 0),
(N'Suat', N'Serdar', '1997-04-11', N'Midfielder', 55, 25, N'Germany', 0),
(N'Ondrej', N'Duda', '1994-12-05', N'Midfielder', 55, 33, N'Slovakia', 0),
(N'Reda', N'Belahyane', '2004-06-01', N'Midfielder', 55, 6, N'Morocco', 0),
(N'Abdou', N'Harroui', '1998-01-13', N'Midfielder', 55, 18, N'Morocco', 0),
(N'Tom?s', N'Suslov', '2002-06-07', N'Midfielder', 55, 31, N'Slovakia', 0),
(N'Grigoris', N'Kastanos', '1998-01-30', N'Midfielder', 55, 20, N'Cyprus', 0),
(N'Darko', N'Lazovi?', '1990-09-15', N'Forward', 55, 8, N'Serbia', 0),
(N'Casper', N'Tengstedt', '2000-06-01', N'Forward', 55, 11, N'Denmark', 0),
(N'Daniel', N'Mosquera', '1999-10-20', N'Forward', 55, 35, N'Colombia', 0),
(N'Amin', N'Sarr', '2001-03-11', N'Forward', 55, 9, N'Sweden', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Pepe', N'Reina', '1982-08-31', N'Goalkeeper', 56, 25, N'Spain', 0),
(N'Emil', N'Audero', '1997-01-18', N'Goalkeeper', 56, 1, N'Italy', 0),
(N'Alberto', N'Moreno', '1992-07-05', N'Defender', 56, 18, N'Spain', 0),
(N'Marc-Oliver', N'Kempf', '1995-01-28', N'Defender', 56, 2, N'Germany', 0),
(N'Alberto', N'Dossena', '1998-10-13', N'Defender', 56, 4, N'Italy', 0),
(N'Edoardo', N'Goldaniga', '1993-11-02', N'Defender', 56, 13, N'Italy', 0),
(N'Ignace', N'Van der Brempt', '2002-04-01', N'Defender', 56, 15, N'Belgium', 0),
(N'Filippo', N'Terracciano', '2003-02-08', N'Defender', 56, 3, N'Italy', 0),
(N'Sergi', N'Roberto', '1992-02-07', N'Midfielder', 56, 20, N'Spain', 0),
(N'M?ximo', N'Perrone', '2003-01-07', N'Midfielder', 56, 23, N'Argentina', 0),
(N'Nico', N'Paz', '2004-09-08', N'Midfielder', 56, 79, N'Argentina', 0),
(N'Luca', N'Mazzitelli', '1995-11-15', N'Midfielder', 56, 36, N'Italy', 0),
(N'Yannik', N'Engelhardt', '2001-02-07', N'Midfielder', 56, 26, N'Germany', 0),
(N'Matthias', N'Braun?der', '2002-03-27', N'Midfielder', 56, 8, N'Austria', 0),
(N'Gabriel', N'Strefezza', '1997-04-18', N'Forward', 56, 7, N'Brazil', 0),
(N'Alieu', N'Fadera', '2001-11-03', N'Forward', 56, 11, N'Gambia', 0),
(N'Lucas', N'da Cunha', '2001-06-09', N'Forward', 56, 10, N'France', 0),
(N'Patrick', N'Cutrone', '1998-01-03', N'Forward', 56, 9, N'Italy', 0),
(N'Andrea', N'Belotti', '1993-12-20', N'Forward', 56, 11, N'Italy', 0),
(N'Alberto', N'Cerri', '1996-04-16', N'Forward', 56, 17, N'Italy', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Simone', N'Scuffet', '1996-05-31', N'Goalkeeper', 57, 22, N'Italy', 0),
(N'Giuseppe', N'Ciocci', '2002-01-24', N'Goalkeeper', 57, 1, N'Italy', 0),
(N'Sebastiano', N'Luperto', '1996-09-06', N'Defender', 57, 6, N'Italy', 0),
(N'Yerry', N'Mina', '1994-09-23', N'Defender', 57, 24, N'Colombia', 0),
(N'Mateusz', N'Wieteska', '1997-02-11', N'Defender', 57, 23, N'Poland', 0),
(N'Adam', N'Obert', '2002-09-04', N'Defender', 57, 33, N'Slovakia', 0),
(N'Gabriele', N'Zappa', '1999-12-22', N'Defender', 57, 28, N'Italy', 0),
(N'Tommaso', N'Augello', '1994-08-30', N'Defender', 57, 3, N'Italy', 0),
(N'Nadir', N'Zortea', '1999-06-19', N'Defender', 57, 19, N'Italy', 0),
(N'Jos?', N'Palomino', '1990-01-05', N'Defender', 57, 15, N'Argentina', 0),
(N'Antoine', N'Makoumbou', '1998-07-18', N'Midfielder', 57, 29, N'Congo', 0),
(N'Razvan', N'Marin', '1996-05-23', N'Midfielder', 57, 18, N'Romania', 0),
(N'Alessandro', N'Deiola', '1995-08-01', N'Midfielder', 57, 14, N'Italy', 0),
(N'Michel', N'Adopo', '2000-07-19', N'Midfielder', 57, 8, N'France', 0),
(N'Gianluca', N'Gaetano', '2000-05-05', N'Midfielder', 57, 70, N'Italy', 0),
(N'Nicolas', N'Viola', '1989-10-12', N'Midfielder', 57, 10, N'Italy', 0),
(N'Zito', N'Luvumbo', '2002-03-09', N'Forward', 57, 77, N'Angola', 0),
(N'Roberto', N'Piccoli', '2001-01-27', N'Forward', 57, 91, N'Italy', 0),
(N'Gianluca', N'Lapadula', '1990-02-07', N'Forward', 57, 9, N'Peru', 0),
(N'Leonardo', N'Pavoletti', '1988-11-26', N'Forward', 57, 30, N'Italy', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Stefano', N'Turati', '2001-09-05', N'Goalkeeper', 58, 30, N'Italy', 0),
(N'Semuel', N'Pizzignacco', '2001-09-01', N'Goalkeeper', 58, 21, N'Italy', 0),
(N'Pablo', N'Mar?', '1993-08-31', N'Defender', 58, 22, N'Spain', 0),
(N'Armando', N'Izzo', '1992-03-02', N'Defender', 58, 4, N'Italy', 0),
(N'Andrea', N'Carboni', '2001-02-04', N'Defender', 58, 44, N'Italy', 0),
(N'Danilo', N'D''Ambrosio', '1988-09-09', N'Defender', 58, 33, N'Italy', 0),
(N'Luca', N'Caldirola', '1991-02-01', N'Defender', 58, 5, N'Italy', 0),
(N'Giorgos', N'Kyriakopoulos', '1996-02-05', N'Defender', 58, 77, N'Greece', 0),
(N'Samuele', N'Birindelli', '1999-07-19', N'Defender', 58, 19, N'Italy', 0),
(N'Matteo', N'Pessina', '1997-04-21', N'Midfielder', 58, 32, N'Italy', 0),
(N'Warren', N'Bondo', '2003-09-15', N'Midfielder', 58, 38, N'France', 0),
(N'Roberto', N'Gagliardini', '1994-04-07', N'Midfielder', 58, 6, N'Italy', 0),
(N'Alessandro', N'Bianco', '2002-10-01', N'Midfielder', 58, 27, N'Italy', 0),
(N'Stefano', N'Sensi', '1995-08-05', N'Midfielder', 58, 12, N'Italy', 0),
(N'Omari', N'Forson', '2004-07-20', N'Forward', 58, 20, N'England', 0),
(N'Dany', N'Mota', '1998-05-02', N'Forward', 58, 47, N'Portugal', 0),
(N'Gianluca', N'Caprari', '1993-07-30', N'Forward', 58, 10, N'Italy', 0),
(N'Daniel', N'Maldini', '2001-10-11', N'Forward', 58, 14, N'Italy', 0),
(N'Milan', N'Djuric', '1990-05-22', N'Forward', 58, 11, N'Bosnia', 0),
(N'Andrea', N'Petagna', '1995-06-30', N'Forward', 58, 37, N'Italy', 0);


INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Wladimiro', N'Falcone', '1995-04-12', N'Goalkeeper', 59, 30, N'Italy', 0),
(N'Christian', N'Fr?chtl', '2000-01-28', N'Goalkeeper', 59, 1, N'Germany', 0),
(N'Federico', N'Baschirotto', '1996-09-20', N'Defender', 59, 6, N'Italy', 0),
(N'Kialonda', N'Gaspar', '1997-09-27', N'Defender', 59, 4, N'Angola', 0),
(N'Balthazar', N'Pierret', '2000-05-18', N'Defender', 59, 75, N'France', 0),
(N'Fr?d?ric', N'Guilbert', '1994-12-24', N'Defender', 59, 12, N'France', 0),
(N'Antonino', N'Gallo', '2000-01-05', N'Defender', 59, 25, N'Italy', 0),
(N'Kevin', N'Bonifazi', '1996-05-19', N'Defender', 59, 21, N'Italy', 0),
(N'Andy', N'Pelmard', '2000-03-12', N'Defender', 59, 19, N'France', 0),
(N'Ylber', N'Ramadani', '1996-04-12', N'Midfielder', 59, 20, N'Albania', 0),
(N'Lassana', N'Coulibaly', '1996-04-10', N'Midfielder', 59, 29, N'Mali', 0),
(N'Hamza', N'Rafia', '1999-04-02', N'Midfielder', 59, 8, N'Tunisia', 0),
(N'Filip', N'Marchwi?ski', '2002-01-10', N'Midfielder', 59, 36, N'Poland', 0),
(N'Mohamed', N'Kaba', '2001-10-27', N'Midfielder', 59, 77, N'France', 0),
(N'Joan', N'Gonz?lez', '2002-02-01', N'Midfielder', 59, 16, N'Spain', 0),
(N'Patrick', N'Dorgu', '2004-10-26', N'Forward', 59, 13, N'Denmark', 0),
(N'Lameck', N'Banda', '2001-01-29', N'Forward', 59, 22, N'Zambia', 0),
(N'Ante', N'Rebi?', '1993-09-21', N'Forward', 59, 3, N'Croatia', 0),
(N'Nikola', N'Krstovi?', '2000-04-05', N'Forward', 59, 9, N'Montenegro', 0),
(N'Santiago', N'Pierotti', '2001-04-03', N'Forward', 59, 50, N'Argentina', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Devis', N'V?squez', '1998-05-12', N'Goalkeeper', 60, 23, N'Colombia', 0),
(N'Federico', N'Brancolini', '2001-07-14', N'Goalkeeper', 60, 12, N'Italy', 0),
(N'Ardian', N'Ismajli', '1996-09-30', N'Defender', 60, 34, N'Albania', 0),
(N'Mattia', N'Viti', '2002-01-24', N'Defender', 60, 21, N'Italy', 0),
(N'Saba', N'Goglichidze', '2004-02-15', N'Defender', 60, 2, N'Georgia', 0),
(N'Sebastiano', N'Luperto', '1996-09-06', N'Defender', 60, 6, N'Italy', 0),
(N'Giuseppe', N'Pezzella', '1997-11-29', N'Defender', 60, 3, N'Italy', 0),
(N'Liberato', N'Cacace', '2000-09-27', N'Defender', 60, 13, N'New Zealand', 0),
(N'Tyronne', N'Ebuehi', '1995-12-16', N'Defender', 60, 24, N'Nigeria', 0),
(N'Junior', N'Sambia', '1996-09-07', N'Defender', 60, 15, N'France', 0),
(N'Liam', N'Henderson', '1996-04-25', N'Midfielder', 60, 6, N'Scotland', 0),
(N'Alberto', N'Grassi', '1995-03-07', N'Midfielder', 60, 5, N'Italy', 0),
(N'Youssef', N'Maleh', '1998-08-22', N'Midfielder', 60, 10, N'Morocco', 0),
(N'Jacopo', N'Fazzini', '2003-03-16', N'Midfielder', 60, 21, N'Italy', 0),
(N'Nicolas', N'Haas', '1996-01-23', N'Midfielder', 60, 32, N'Switzerland', 0),
(N'Tino', N'Anjorin', '2001-11-23', N'Midfielder', 60, 8, N'England', 0),
(N'Emmanuel', N'Gyasi', '1994-01-11', N'Forward', 60, 11, N'Ghana', 0),
(N'Lorenzo', N'Colombo', '2002-03-08', N'Forward', 60, 29, N'Italy', 0),
(N'Sebastiano', N'Esposito', '2002-07-02', N'Forward', 60, 99, N'Italy', 0),
(N'Pietro', N'Pellegri', '2001-03-17', N'Forward', 60, 9, N'Italy', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Jesse', N'Joronen', '1993-03-21', N'Goalkeeper', 61, 1, N'Finland', 0),
(N'Filip', N'Stankovi?', '2002-02-25', N'Goalkeeper', 61, 35, N'Serbia', 0),
(N'Michael', N'Svoboda', '1998-10-15', N'Defender', 61, 30, N'Austria', 0),
(N'Jay', N'Idzes', '2000-06-02', N'Defender', 61, 4, N'Indonesia', 0),
(N'Marin', N'?verko', '1998-02-04', N'Defender', 61, 15, N'Croatia', 0),
(N'Joel', N'Altare', '1998-01-19', N'Defender', 61, 15, N'Italy', 0),
(N'Ridgeciano', N'Haps', '1993-06-12', N'Defender', 61, 5, N'Suriname', 0),
(N'Francesco', N'Zampano', '1993-09-30', N'Defender', 61, 7, N'Italy', 0),
(N'Antonio', N'Candela', '2000-04-27', N'Defender', 61, 27, N'Italy', 0),
(N'Gianluca', N'Busio', '2002-05-28', N'Midfielder', 61, 6, N'USA', 0),
(N'Alfred', N'Duncan', '1993-03-10', N'Midfielder', 61, 32, N'Ghana', 0),
(N'Hans Nicolussi', N'Caviglia', '2000-06-18', N'Midfielder', 61, 14, N'Italy', 0),
(N'Magnus', N'Andersen', '1999-05-10', N'Midfielder', 61, 38, N'Denmark', 0),
(N'Mikael', N'Ellertsson', '2002-03-11', N'Midfielder', 61, 77, N'Iceland', 0),
(N'Issa', N'Doumbia', '2003-01-28', N'Midfielder', 61, 22, N'Italy', 0),
(N'Gaetano', N'Oristanio', '2002-09-28', N'Forward', 61, 11, N'Italy', 0),
(N'Joel', N'Pohjanpalo', '1994-09-13', N'Forward', 61, 20, N'Finland', 0),
(N'Christian', N'Gytkj?r', '1990-05-06', N'Forward', 61, 9, N'Denmark', 0),
(N'John', N'Yeboah', '2000-06-23', N'Forward', 61, 10, N'Ecuador', 0),
(N'Antonio', N'Raimondo', '2004-03-18', N'Forward', 61, 99, N'Italy', 0);
















INSERT INTO Team (Name, City, Champ_ID, FoundedYear, ShortName)
VALUES 
(N'Bayer 04 Leverkusen', N'Leverkusen', 4, 1904, N'B04'),
(N'FC Bayern M?nchen', N'Munich', 4, 1900, N'FCB'),
(N'VfB Stuttgart', N'Stuttgart', 4, 1893, N'VfB'),
(N'RB Leipzig', N'Leipzig', 4, 2009, N'RBL'),
(N'Borussia Dortmund', N'Dortmund', 4, 1909, N'BVB'),
(N'Eintracht Frankfurt', N'Frankfurt', 4, 1899, N'SGE'),
(N'TSG 1899 Hoffenheim', N'Sinsheim', 4, 1899, N'TSG'),
(N'SC Freiburg', N'Freiburg', 4, 1904, N'SCF'),
(N'SV Werder Bremen', N'Bremen', 4, 1899, N'SVW'),
(N'FC Augsburg', N'Augsburg', 4, 1907, N'FCA'),
(N'1. FC Heidenheim', N'Heidenheim', 4, 1846, N'FCH'),
(N'Borussia M?nchengladbach', N'M?nchengladbach', 4, 1900, N'BMG'),
(N'1. FC Union Berlin', N'Berlin', 4, 1966, N'FCU'),
(N'VfL Wolfsburg', N'Wolfsburg', 4, 1945, N'WOB'),
(N'1. FSV Mainz 05', N'Mainz', 4, 1905, N'M05'),
(N'VfL Bochum', N'Bochum', 4, 1848, N'BOC'),
(N'FC St. Pauli', N'Hamburg', 4, 1910, N'STP'),
(N'Holstein Kiel', N'Kiel', 4, 1900, N'KSV');

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Lukas', N'Hradecky', '1989-11-24', N'Goalkeeper', 62, 1, N'Finland', 0),
(N'Matej', N'Kovar', '2000-05-17', N'Goalkeeper', 62, 17, N'Czech Republic', 0),
(N'Edmond', N'Tapsoba', '1999-02-02', N'Defender', 62, 12, N'Burkina Faso', 0),
(N'Jonathan', N'Tah', '1996-02-11', N'Defender', 62, 4, N'Germany', 0),
(N'Piero', N'Hincapi?', '2002-01-09', N'Defender', 62, 3, N'Ecuador', 0),
(N'Jeanuel', N'Belocian', '2005-02-17', N'Defender', 62, 44, N'France', 0),
(N'Alejandro', N'Grimaldo', '1995-09-20', N'Defender', 62, 20, N'Spain', 0),
(N'Jeremie', N'Frimpong', '2000-12-10', N'Defender', 62, 30, N'Netherlands', 0),
(N'Nordi', N'Mukiele', '1997-11-01', N'Defender', 62, 23, N'France', 0),
(N'Granit', N'Xhaka', '1992-09-27', N'Midfielder', 62, 34, N'Switzerland', 0),
(N'Robert', N'Andrich', '1994-09-22', N'Midfielder', 62, 8, N'Germany', 0),
(N'Aleix', N'Garc?a', '1997-06-28', N'Midfielder', 62, 24, N'Spain', 0),
(N'Exequiel', N'Palacios', '1998-10-05', N'Midfielder', 62, 25, N'Argentina', 0),
(N'Florian', N'Wirtz', '2003-05-03', N'Midfielder', 62, 10, N'Germany', 0),
(N'Jonas', N'Hofmann', '1992-07-14', N'Midfielder', 62, 7, N'Germany', 0),
(N'Amine', N'Adli', '2000-05-10', N'Forward', 62, 21, N'Morocco', 0),
(N'Martin', N'Terrier', '1997-03-04', N'Forward', 62, 11, N'France', 0),
(N'Victor', N'Boniface', '2000-12-23', N'Forward', 62, 22, N'Nigeria', 0),
(N'Patrik', N'Schick', '1996-01-24', N'Forward', 62, 14, N'Czech Republic', 0),
(N'Nathan', N'Tella', '1999-07-05', N'Forward', 62, 19, N'Nigeria', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Manuel', N'Neuer', '1986-03-27', N'Goalkeeper', 63, 1, N'Germany', 0),
(N'Sven', N'Ulreich', '1988-08-03', N'Goalkeeper', 63, 26, N'Germany', 0),
(N'Dayot', N'Upamecano', '1998-10-27', N'Defender', 63, 2, N'France', 0),
(N'Kim', N'Min-jae', '1996-11-15', N'Defender', 63, 3, N'South Korea', 0),
(N'Hiroki', N'Ito', '1999-05-12', N'Defender', 63, 21, N'Japan', 0),
(N'Eric', N'Dier', '1994-01-15', N'Defender', 63, 15, N'England', 0),
(N'Alphonso', N'Davies', '2000-11-02', N'Defender', 63, 19, N'Canada', 0),
(N'Rapha?l', N'Guerreiro', '1993-12-22', N'Defender', 63, 22, N'Portugal', 0),
(N'Sacha', N'Boey', '2000-09-13', N'Defender', 63, 23, N'France', 0),
(N'Joshua', N'Kimmich', '1995-02-08', N'Midfielder', 63, 6, N'Germany', 0),
(N'Jo?o', N'Palhinha', '1995-07-09', N'Midfielder', 63, 16, N'Portugal', 0),
(N'Leon', N'Goretzka', '1995-02-06', N'Midfielder', 63, 8, N'Germany', 0),
(N'Aleksandar', N'Pavlovi?', '2004-05-03', N'Midfielder', 63, 45, N'Germany', 0),
(N'Konrad', N'Laimer', '1997-05-27', N'Midfielder', 63, 27, N'Austria', 0),
(N'Jamal', N'Musiala', '2003-02-26', N'Midfielder', 63, 42, N'Germany', 0),
(N'Thomas', N'M?ller', '1989-09-13', N'Forward', 63, 25, N'Germany', 0),
(N'Harry', N'Kane', '1993-07-28', N'Forward', 63, 9, N'England', 0),
(N'Leroy', N'San?', '1996-01-11', N'Forward', 63, 10, N'Germany', 0),
(N'Michael', N'Olise', '2001-12-12', N'Forward', 63, 17, N'France', 0),
(N'Serge', N'Gnabry', '1995-07-14', N'Forward', 63, 7, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Alexander', N'N?bel', '1996-09-30', N'Goalkeeper', 64, 33, N'Germany', 0),
(N'Fabian', N'Bredlow', '1995-03-02', N'Goalkeeper', 64, 1, N'Germany', 0),
(N'Jeff', N'Chabot', '1998-02-12', N'Defender', 64, 24, N'Germany', 0),
(N'Anthony', N'Rouault', '2001-05-29', N'Defender', 64, 29, N'France', 0),
(N'Anrie', N'Chase', '2004-03-24', N'Defender', 64, 45, N'Japan', 0),
(N'Dan-Axel', N'Zagadou', '1999-06-03', N'Defender', 64, 2, N'France', 0),
(N'Maximilian', N'Mittelst?dt', '1997-03-18', N'Defender', 64, 7, N'Germany', 0),
(N'Frans', N'Kr?tzig', '2003-01-14', N'Defender', 64, 13, N'Germany', 0),
(N'Josha', N'Vagnoman', '2000-12-11', N'Defender', 64, 4, N'Germany', 0),
(N'Pascal', N'Stenzel', '1996-03-20', N'Defender', 64, 15, N'Germany', 0),
(N'Angelo', N'Stiller', '2001-04-04', N'Midfielder', 64, 6, N'Germany', 0),
(N'Atakan', N'Karazor', '1996-10-13', N'Midfielder', 64, 16, N'Germany', 0),
(N'Enzo', N'Millot', '2002-07-17', N'Midfielder', 64, 8, N'France', 0),
(N'Chris', N'F?hrich', '1998-01-09', N'Midfielder', 64, 27, N'Germany', 0),
(N'Fabian', N'Rieder', '2002-02-16', N'Midfielder', 64, 32, N'Switzerland', 0),
(N'Jamie', N'Leweling', '2001-02-26', N'Midfielder', 64, 18, N'Germany', 0),
(N'Deniz', N'Undav', '1996-07-19', N'Forward', 64, 26, N'Germany', 0),
(N'Ermedin', N'Demirovi?', '1998-03-25', N'Forward', 64, 9, N'Bosnia', 0),
(N'El Bilal', N'Tour?', '2001-10-03', N'Forward', 64, 10, N'Mali', 0),
(N'Nick', N'Woltemade', '2002-02-14', N'Forward', 64, 17, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'P?ter', N'Gul?csi', '1990-05-06', N'Goalkeeper', 65, 1, N'Hungary', 0),
(N'Maarten', N'Vandevoordt', '2002-02-26', N'Goalkeeper', 65, 26, N'Belgium', 0),
(N'Willi', N'Orb?n', '1992-11-03', N'Defender', 65, 4, N'Hungary', 0),
(N'Castello', N'Lukeba', '2002-12-17', N'Defender', 65, 23, N'France', 0),
(N'Lutsharel', N'Geertruida', '2000-07-18', N'Defender', 65, 3, N'Netherlands', 0),
(N'El Chadaille', N'Bitshiabu', '2005-05-16', N'Defender', 65, 5, N'France', 0),
(N'David', N'Raum', '1998-04-22', N'Defender', 65, 22, N'Germany', 0),
(N'Benjamin', N'Henrichs', '1997-02-23', N'Defender', 65, 39, N'Germany', 0),
(N'Lukas', N'Klostermann', '1996-06-03', N'Defender', 65, 16, N'Germany', 0),
(N'Xaver', N'Schlager', '1997-09-28', N'Midfielder', 65, 24, N'Austria', 0),
(N'Nicolas', N'Seiwald', '2001-05-04', N'Midfielder', 65, 13, N'Austria', 0),
(N'Amadou', N'Haidara', '1998-01-31', N'Midfielder', 65, 8, N'Mali', 0),
(N'Arthur', N'Vermeeren', '2005-02-07', N'Midfielder', 65, 18, N'Belgium', 0),
(N'Assan', N'Ou?draogo', '2006-05-09', N'Midfielder', 65, 11, N'Germany', 0),
(N'Xavi', N'Simons', '2003-04-21', N'Midfielder', 65, 20, N'Netherlands', 0),
(N'Christoph', N'Baumgartner', '1999-08-01', N'Midfielder', 65, 14, N'Austria', 0),
(N'Eljif', N'Elmas', '1999-09-24', N'Midfielder', 65, 6, N'North Macedonia', 0),
(N'Lo?s', N'Openda', '2000-02-16', N'Forward', 65, 11, N'Belgium', 0),
(N'Benjamin', N'?e?ko', '2003-05-31', N'Forward', 65, 30, N'Slovenia', 0),
(N'Yussuf', N'Poulsen', '1994-06-15', N'Forward', 65, 9, N'Denmark', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Gregor', N'Kobel', '1997-12-06', N'Goalkeeper', 66, 1, N'Switzerland', 0),
(N'Alexander', N'Meyer', '1991-04-13', N'Goalkeeper', 66, 33, N'Germany', 0),
(N'Nico', N'Schlotterbeck', '1999-12-01', N'Defender', 66, 4, N'Germany', 0),
(N'Waldemar', N'Anton', '1996-07-20', N'Defender', 66, 3, N'Germany', 0),
(N'Niklas', N'S?le', '1995-09-03', N'Defender', 66, 25, N'Germany', 0),
(N'Yan', N'Couto', '2002-06-03', N'Defender', 66, 2, N'Brazil', 0),
(N'Julian', N'Ryerson', '1997-11-17', N'Defender', 66, 26, N'Norway', 0),
(N'Ramy', N'Bensebaini', '1995-04-16', N'Defender', 66, 5, N'Algeria', 0),
(N'Emre', N'Can', '1994-01-12', N'Midfielder', 66, 23, N'Germany', 0),
(N'Pascal', N'Gro?', '1991-06-15', N'Midfielder', 66, 13, N'Germany', 0),
(N'Felix', N'Nmecha', '2000-10-10', N'Midfielder', 66, 8, N'Germany', 0),
(N'Marcel', N'Sabitzer', '1994-03-17', N'Midfielder', 66, 20, N'Austria', 0),
(N'Julian', N'Brandt', '1996-05-02', N'Midfielder', 66, 10, N'Germany', 0),
(N'Giovanni', N'Reyna', '2002-11-13', N'Midfielder', 66, 7, N'USA', 0),
(N'Cole', N'Campbell', '2006-02-20', N'Midfielder', 66, 32, N'USA', 0),
(N'Jamie', N'Gittens', '2004-08-08', N'Forward', 66, 43, N'England', 0),
(N'Karim', N'Adeyemi', '2002-01-18', N'Forward', 66, 27, N'Germany', 0),
(N'Donyell', N'Malen', '1999-01-19', N'Forward', 66, 21, N'Netherlands', 0),
(N'Serhou', N'Guirassy', '1996-03-12', N'Forward', 66, 9, N'Guinea', 0),
(N'Maximilian', N'Beier', '2002-10-17', N'Forward', 66, 14, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Kevin', N'Trapp', '1990-07-08', N'Goalkeeper', 67, 1, N'Germany', 0),
(N'Kaua', N'Santos', '2003-04-11', N'Goalkeeper', 67, 40, N'Brazil', 0),
(N'Robin', N'Koch', '1996-07-17', N'Defender', 67, 4, N'Germany', 0),
(N'Arthur', N'Theate', '2000-05-25', N'Defender', 67, 3, N'Belgium', 0),
(N'Tuta', N'Silva', '1999-07-04', N'Defender', 67, 35, N'Brazil', 0),
(N'Aur?le', N'Amenda', '2003-07-31', N'Defender', 67, 5, N'Switzerland', 0),
(N'Niels', N'Nkounkou', '2000-11-01', N'Defender', 67, 29, N'France', 0),
(N'Rasmus', N'Kristensen', '1997-07-11', N'Defender', 67, 13, N'Denmark', 0),
(N'Ellyes', N'Skhiri', '1995-05-10', N'Midfielder', 67, 15, N'Tunisia', 0),
(N'Hugo', N'Larsson', '2004-06-27', N'Midfielder', 67, 16, N'Sweden', 0),
(N'Mario', N'G?tze', '1992-06-03', N'Midfielder', 67, 27, N'Germany', 0),
(N'Oscar', N'H?jlund', '2005-01-04', N'Midfielder', 67, 6, N'Denmark', 0),
(N'Mahmoud', N'Dahoud', '1996-01-01', N'Midfielder', 67, 18, N'Germany', 0),
(N'Junior', N'Dina Ebimbe', '2000-11-21', N'Midfielder', 67, 26, N'France', 0),
(N'Fares', N'Cha?bi', '2002-11-28', N'Forward', 67, 8, N'Algeria', 0),
(N'Ansgar', N'Knauff', '2002-01-10', N'Forward', 67, 36, N'Germany', 0),
(N'Omar', N'Marmoush', '1999-02-07', N'Forward', 67, 7, N'Egypt', 0),
(N'Hugo', N'Ekitik?', '2002-06-20', N'Forward', 67, 11, N'France', 0),
(N'Igor', N'Matanovi?', '2003-03-31', N'Forward', 67, 9, N'Croatia', 0),
(N'Can', N'Uzun', '2005-11-11', N'Forward', 67, 20, N'Turkey', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Oliver', N'Baumann', '1990-06-02', N'Goalkeeper', 68, 1, N'Germany', 0),
(N'Luca', N'Philipp', '2000-11-28', N'Goalkeeper', 68, 37, N'Germany', 0),
(N'Anton', N'Stach', '1998-11-15', N'Defender', 68, 16, N'Germany', 0),
(N'Kevin', N'Akpoguma', '1995-04-19', N'Defender', 68, 25, N'Nigeria', 0),
(N'Ozan', N'Kabak', '2000-03-25', N'Defender', 68, 5, N'Turkey', 0),
(N'Arthur', N'Chaves', '2001-01-29', N'Defender', 68, 4, N'Brazil', 0),
(N'Robin', N'Hran??', '2000-01-29', N'Defender', 68, 2, N'Czech Republic', 0),
(N'Pavel', N'Kade??bek', '1992-04-25', N'Defender', 68, 3, N'Czech Republic', 0),
(N'David', N'Jur?sek', '2000-08-07', N'Defender', 68, 19, N'Czech Republic', 0),
(N'Florian', N'Grillitsch', '1995-08-07', N'Midfielder', 68, 11, N'Austria', 0),
(N'Grischa', N'Pr?mel', '1995-01-09', N'Midfielder', 68, 6, N'Germany', 0),
(N'Tom', N'Bischof', '2005-06-28', N'Midfielder', 68, 7, N'Germany', 0),
(N'Umut', N'Tohumcu', '2004-08-11', N'Midfielder', 68, 17, N'Germany', 0),
(N'Alexander', N'Prass', '2001-05-26', N'Midfielder', 68, 8, N'Austria', 0),
(N'Dennis', N'Geiger', '1998-06-14', N'Midfielder', 68, 20, N'Germany', 0),
(N'Andrej', N'Kramari?', '1991-06-19', N'Forward', 68, 27, N'Croatia', 0),
(N'Adam', N'Hlo?ek', '2002-07-25', N'Forward', 68, 23, N'Czech Republic', 0),
(N'Marius', N'B?lter', '1993-03-29', N'Forward', 68, 21, N'Germany', 0),
(N'Mergim', N'Berisha', '1998-05-11', N'Forward', 68, 10, N'Germany', 0),
(N'Haris', N'Tabakovi?', '1994-06-20', N'Forward', 68, 26, N'Bosnia', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Noah', N'Atubolu', '2002-05-25', N'Goalkeeper', 69, 1, N'Germany', 0),
(N'Florian', N'M?ller', '1997-11-13', N'Goalkeeper', 69, 21, N'Germany', 0),
(N'Matthias', N'Ginter', '1994-01-19', N'Defender', 69, 28, N'Germany', 0),
(N'Philipp', N'Lienhart', '1996-07-11', N'Defender', 69, 3, N'Austria', 0),
(N'Max', N'Rosenfelder', '2003-02-10', N'Defender', 69, 37, N'Germany', 0),
(N'Christian', N'G?nter', '1993-02-28', N'Defender', 69, 30, N'Germany', 0),
(N'Jordy', N'Makengo', '2001-08-03', N'Defender', 69, 33, N'France', 0),
(N'Lukas', N'K?bler', '1992-08-30', N'Defender', 69, 17, N'Germany', 0),
(N'Kiliann', N'Sildillia', '2002-05-16', N'Defender', 69, 25, N'France', 0),
(N'Maximilian', N'Eggestein', '1996-12-08', N'Midfielder', 69, 8, N'Germany', 0),
(N'Nicolas', N'H?fler', '1990-03-09', N'Midfielder', 69, 27, N'Germany', 0),
(N'Patrick', N'Osterhage', '2000-02-01', N'Midfielder', 69, 6, N'Germany', 0),
(N'Merlin', N'R?hl', '2002-07-05', N'Midfielder', 69, 34, N'Germany', 0),
(N'Ritsu', N'Doan', '1998-06-16', N'Midfielder', 69, 42, N'Japan', 0),
(N'Vincenzo', N'Grifo', '1993-04-07', N'Midfielder', 69, 32, N'Italy', 0),
(N'Florent', N'Muslija', '1998-07-06', N'Midfielder', 69, 23, N'Kosovo', 0),
(N'Eren', N'Dink?i', '2001-12-13', N'Forward', 69, 11, N'Turkey', 0),
(N'Michael', N'Gregoritsch', '1994-04-18', N'Forward', 69, 38, N'Austria', 0),
(N'Junior', N'Adamu', '2001-06-06', N'Forward', 69, 20, N'Austria', 0),
(N'Lucas', N'H?ler', '1994-07-10', N'Forward', 69, 9, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Michael', N'Zetterer', '1995-07-12', N'Goalkeeper', 70, 1, N'Germany', 0),
(N'Mio', N'Backhaus', '2004-04-16', N'Goalkeeper', 70, 30, N'Germany', 0),
(N'Marco', N'Friedl', '1998-03-16', N'Defender', 70, 4, N'Austria', 0),
(N'Milo?', N'Veljkovi?', '1995-09-26', N'Defender', 70, 13, N'Serbia', 0),
(N'Niklas', N'Stark', '1995-04-14', N'Defender', 70, 5, N'Germany', 0),
(N'Amos', N'Pieper', '1998-01-17', N'Defender', 70, 22, N'Germany', 0),
(N'Anthony', N'Jung', '1991-11-03', N'Defender', 70, 3, N'Germany', 0),
(N'Mitchell', N'Weiser', '1994-04-21', N'Defender', 70, 8, N'Germany', 0),
(N'Felix', N'Agu', '1999-09-27', N'Defender', 70, 27, N'Germany', 0),
(N'Derrick', N'K?hn', '1999-02-04', N'Defender', 70, 19, N'Germany', 0),
(N'Jens', N'Stage', '1996-11-08', N'Midfielder', 70, 6, N'Denmark', 0),
(N'Senne', N'Lynen', '1999-02-19', N'Midfielder', 70, 14, N'Belgium', 0),
(N'Leonardo', N'Bittencourt', '1993-12-19', N'Midfielder', 70, 10, N'Germany', 0),
(N'Romano', N'Schmid', '2000-01-27', N'Midfielder', 70, 20, N'Austria', 0),
(N'Isak', N'Hansen-Aar?en', '2004-08-22', N'Midfielder', 70, 21, N'Norway', 0),
(N'Olivier', N'Deman', '2000-04-06', N'Midfielder', 70, 2, N'Belgium', 0),
(N'Marvin', N'Ducksch', '1994-03-07', N'Forward', 70, 7, N'Germany', 0),
(N'Marco', N'Gr?ll', '1998-07-06', N'Forward', 70, 11, N'Austria', 0),
(N'Justin', N'Njinmah', '2000-11-15', N'Forward', 70, 17, N'Germany', 0),
(N'Keke', N'Topp', '2004-03-25', N'Forward', 70, 42, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Nediljko', N'Labrovi?', '1999-10-10', N'Goalkeeper', 71, 1, N'Croatia', 0),
(N'Finn', N'Dahmen', '1998-03-27', N'Goalkeeper', 71, 22, N'Germany', 0),
(N'Jeffrey', N'Gouweleeuw', '1991-07-10', N'Defender', 71, 6, N'Netherlands', 0),
(N'Keven', N'Schlotterbeck', '1997-04-28', N'Defender', 71, 31, N'Germany', 0),
(N'Reece', N'Oxford', '1998-12-16', N'Defender', 71, 4, N'England', 0),
(N'Maximilian', N'Bauer', '2000-02-09', N'Defender', 71, 23, N'Germany', 0),
(N'Mads', N'Pedersen', '1996-09-01', N'Defender', 71, 3, N'Denmark', 0),
(N'Dimitrios', N'Giannoulis', '1995-10-17', N'Defender', 71, 13, N'Greece', 0),
(N'Marius', N'Wolf', '1995-05-27', N'Defender', 71, 11, N'Germany', 0),
(N'Chrislain', N'Matsima', '2002-05-15', N'Defender', 71, 5, N'France', 0),
(N'Kristijan', N'Jaki?', '1997-05-14', N'Midfielder', 71, 17, N'Croatia', 0),
(N'Frank', N'Onyeka', '1998-01-01', N'Midfielder', 71, 8, N'Nigeria', 0),
(N'Arne', N'Maier', '1999-01-08', N'Midfielder', 71, 10, N'Germany', 0),
(N'Elvis', N'Rexhbe?aj', '1997-11-01', N'Midfielder', 71, 19, N'Germany', 0),
(N'Fredrik', N'Jensen', '1997-09-09', N'Midfielder', 71, 24, N'Finland', 0),
(N'Alexis', N'Claude-Maurice', '1998-06-06', N'Midfielder', 67, 20, N'France', 0),
(N'Ruben', N'Vargas', '1998-08-05', N'Forward', 71, 16, N'Switzerland', 0),
(N'Phillip', N'Tietz', '1997-07-09', N'Forward', 71, 21, N'Germany', 0),
(N'Samuel', N'Essende', '1998-01-23', N'Forward', 71, 9, N'DR Congo', 0),
(N'Steve', N'Mouni?', '1994-09-29', N'Forward', 71, 15, N'Benin', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Kevin', N'M?ller', '1991-04-11', N'Goalkeeper', 72, 1, N'Germany', 0),
(N'Vitus', N'Eicher', '1990-11-05', N'Goalkeeper', 72, 22, N'Germany', 0),
(N'Patrick', N'Mainka', '1994-11-06', N'Defender', 72, 6, N'Germany', 0),
(N'Benedikt', N'Gimber', '1997-02-19', N'Defender', 72, 5, N'Germany', 0),
(N'Tim', N'Siersleben', '2000-03-09', N'Defender', 72, 2, N'Germany', 0),
(N'Jonas', N'F?hrenbach', '1996-01-26', N'Defender', 72, 19, N'Germany', 0),
(N'Marnon', N'Busch', '1994-12-08', N'Defender', 72, 2, N'Germany', 0),
(N'Haktab', N'Traor?', '1998-02-04', N'Defender', 72, 23, N'Germany', 0),
(N'Lennard', N'Maloney', '1999-10-08', N'Midfielder', 72, 33, N'USA', 0),
(N'Jan', N'Sch?ppner', '1999-06-12', N'Midfielder', 72, 3, N'Germany', 0),
(N'Niklas', N'Dorsch', '1998-01-15', N'Midfielder', 72, 30, N'Germany', 0),
(N'Adrian', N'Beck', '1997-06-09', N'Midfielder', 72, 21, N'Germany', 0),
(N'Luca', N'Kerber', '2002-03-10', N'Midfielder', 72, 20, N'Germany', 0),
(N'Paul', N'Wanner', '2005-12-23', N'Midfielder', 72, 10, N'Germany', 0),
(N'Sirlord', N'Conteh', '1996-07-09', N'Forward', 72, 31, N'Germany', 0),
(N'Leo', N'Scienza', '1998-09-13', N'Forward', 72, 8, N'Brazil', 0),
(N'Mathias', N'Honsak', '1996-12-20', N'Forward', 72, 17, N'Austria', 0),
(N'Marvin', N'Pieringer', '1999-10-04', N'Forward', 72, 9, N'Germany', 0),
(N'Mikkel', N'Kaufmann', '2001-01-03', N'Forward', 72, 14, N'Denmark', 0),
(N'Maximilian', N'Breunig', '2000-08-14', N'Forward', 72, 11, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Moritz', N'Nicolas', '1997-10-21', N'Goalkeeper', 73, 33, N'Germany', 0),
(N'Jonas', N'Omlin', '1994-01-10', N'Goalkeeper', 73, 1, N'Switzerland', 0),
(N'Nico', N'Elvedi', '1996-09-30', N'Defender', 73, 30, N'Switzerland', 0),
(N'Ko', N'Itakura', '1997-01-27', N'Defender', 73, 3, N'Japan', 0),
(N'Maximilian', N'W?ber', '1998-02-04', N'Defender', 73, 39, N'Austria', 0),
(N'Marvin', N'Friedrich', '1995-12-13', N'Defender', 73, 15, N'Germany', 0),
(N'Luca', N'Netz', '2003-05-15', N'Defender', 73, 20, N'Germany', 0),
(N'Joe', N'Scally', '2002-12-31', N'Defender', 73, 29, N'USA', 0),
(N'Stefan', N'Lainer', '1992-08-27', N'Defender', 73, 22, N'Austria', 0),
(N'Julian', N'Weigl', '1995-09-08', N'Midfielder', 73, 8, N'Germany', 0),
(N'Manu', N'Kon?', '2001-05-17', N'Midfielder', 73, 17, N'France', 0),
(N'Rocco', N'Reitz', '2002-05-29', N'Midfielder', 73, 27, N'Germany', 0),
(N'Florian', N'Neuhaus', '1997-03-16', N'Midfielder', 73, 10, N'Germany', 0),
(N'Kevin', N'St?ger', '1993-08-27', N'Midfielder', 73, 11, N'Austria', 0),
(N'Franck', N'Honorat', '1996-08-11', N'Midfielder', 73, 9, N'France', 0),
(N'Robin', N'Hack', '1998-08-27', N'Forward', 73, 22, N'Germany', 0),
(N'Alassane', N'Pl?a', '1993-03-10', N'Forward', 73, 14, N'France', 0),
(N'Tim', N'Kleindienst', '1995-08-31', N'Forward', 73, 11, N'Germany', 0),
(N'Tomas', N'?van?ara', '2000-08-13', N'Forward', 73, 31, N'Czech Republic', 0),
(N'Nathan', N'Ngoumou', '2000-03-14', N'Forward', 73, 19, N'France', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Frederik', N'R?nnow', '1992-08-04', N'Goalkeeper', 74, 1, N'Denmark', 0),
(N'Alexander', N'Schwolow', '1992-06-02', N'Goalkeeper', 74, 37, N'Germany', 0),
(N'Kevin', N'Vogt', '1991-09-23', N'Defender', 74, 2, N'Germany', 0),
(N'Danilho', N'Doekhi', '1998-06-30', N'Defender', 74, 5, N'Netherlands', 0),
(N'Diogo', N'Leite', '1999-01-23', N'Defender', 74, 4, N'Portugal', 0),
(N'Leopold', N'Querfeld', '2003-12-20', N'Defender', 74, 14, N'Austria', 0),
(N'Christopher', N'Trimmel', '1987-02-24', N'Defender', 74, 28, N'Austria', 0),
(N'Tom', N'Rothe', '2004-10-29', N'Defender', 74, 23, N'Germany', 0),
(N'Josip', N'Juranovi?', '1995-08-16', N'Defender', 74, 18, N'Croatia', 0),
(N'Janik', N'Haberer', '1994-04-02', N'Midfielder', 74, 19, N'Germany', 0),
(N'Lucas', N'Tousart', '1997-04-29', N'Midfielder', 74, 29, N'France', 0),
(N'Andr?s', N'Sch?fer', '1999-04-13', N'Midfielder', 74, 13, N'Hungary', 0),
(N'Aljoscha', N'Kemlein', '2004-08-02', N'Midfielder', 74, 36, N'Germany', 0),
(N'L?szl?', N'B?nes', '1997-09-09', N'Midfielder', 74, 20, N'Slovakia', 0),
(N'Rani', N'Khedira', '1994-01-27', N'Midfielder', 74, 8, N'Germany', 0),
(N'Jeong', N'Woo-yeong', '1999-09-20', N'Forward', 74, 11, N'South Korea', 0),
(N'Yorbe', N'Vertessen', '2001-01-08', N'Forward', 74, 32, N'Belgium', 0),
(N'Jordan', N'Siebatcheu', '1996-04-26', N'Forward', 74, 45, N'USA', 0),
(N'Benedict', N'Hollerbach', '2001-05-17', N'Forward', 74, 16, N'Germany', 0),
(N'Ivan', N'Prtajin', '1996-05-14', N'Forward', 74, 15, N'Croatia', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Kamil', N'Grabara', '1999-01-08', N'Goalkeeper', 75, 1, N'Poland', 0),
(N'Marius', N'M?ller', '1993-07-12', N'Goalkeeper', 75, 29, N'Germany', 0),
(N'Sebastiaan', N'Bornauw', '1999-03-22', N'Defender', 75, 3, N'Belgium', 0),
(N'Konstantinos', N'Koulierakis', '2003-11-28', N'Defender', 75, 4, N'Greece', 0),
(N'C?dric', N'Zesiger', '1998-06-24', N'Defender', 75, 5, N'Switzerland', 0),
(N'Denis', N'Vavro', '1996-04-10', N'Defender', 75, 25, N'Slovakia', 0),
(N'Joakim', N'M?hle', '1997-05-20', N'Defender', 75, 21, N'Denmark', 0),
(N'Rog?rio', N'Oliveira', '1998-01-13', N'Defender', 75, 13, N'Brazil', 0),
(N'Ridle', N'Baku', '1998-04-08', N'Defender', 75, 20, N'Germany', 0),
(N'Kilian', N'Fischer', '2000-10-12', N'Defender', 75, 2, N'Germany', 0),
(N'Maximilian', N'Arnold', '1994-05-27', N'Midfielder', 75, 27, N'Germany', 0),
(N'Mattias', N'Svanberg', '1999-01-05', N'Midfielder', 75, 32, N'Sweden', 0),
(N'Salih', N'?zcan', '1998-01-11', N'Midfielder', 75, 8, N'Turkey', 0),
(N'Yannick', N'Gerhardt', '1994-03-13', N'Midfielder', 75, 31, N'Germany', 0),
(N'Lovro', N'Majer', '1998-01-17', N'Midfielder', 75, 19, N'Croatia', 0),
(N'Bence', N'D?rdai', '2006-01-24', N'Midfielder', 75, 24, N'Germany', 0),
(N'Jonas', N'Wind', '1999-02-07', N'Forward', 75, 23, N'Denmark', 0),
(N'Mohamed', N'Amoura', '2000-05-09', N'Forward', 75, 9, N'Algeria', 0),
(N'Tiago', N'Tom?s', '2002-06-16', N'Forward', 75, 11, N'Portugal', 0),
(N'Kevin', N'Behrens', '1991-02-03', N'Forward', 75, 17, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Robin', N'Zentner', '1994-10-28', N'Goalkeeper', 76, 27, N'Germany', 0),
(N'Lasse', N'Rie?', '2001-07-27', N'Goalkeeper', 76, 33, N'Germany', 0),
(N'Moritz', N'Jenz', '1999-04-30', N'Defender', 76, 3, N'Germany', 0),
(N'Dominik', N'Kohr', '1994-01-31', N'Defender', 76, 31, N'Germany', 0),
(N'Andreas', N'Hanche-Olsen', '1997-01-17', N'Defender', 76, 25, N'Norway', 0),
(N'Stefan', N'Bell', '1991-08-24', N'Defender', 76, 16, N'Germany', 0),
(N'Maxim', N'Leitsch', '1998-05-18', N'Defender', 76, 5, N'Germany', 0),
(N'Phillipp', N'Mwene', '1994-01-29', N'Defender', 76, 2, N'Austria', 0),
(N'Silvan', N'Widmer', '1993-03-05', N'Defender', 76, 30, N'Switzerland', 0),
(N'Anthony', N'Caci', '1997-07-01', N'Defender', 76, 19, N'France', 0),
(N'Nadiem', N'Amiri', '1996-10-27', N'Midfielder', 76, 18, N'Germany', 0),
(N'Kaishu', N'Sano', '2000-12-30', N'Midfielder', 76, 6, N'Japan', 0),
(N'Lee', N'Jae-sung', '1992-08-10', N'Midfielder', 76, 7, N'South Korea', 0),
(N'Hyun-seok', N'Hong', '1999-06-16', N'Midfielder', 76, 14, N'South Korea', 0),
(N'Niklas', N'Tauer', '2001-02-17', N'Midfielder', 76, 24, N'Germany', 0),
(N'Paul', N'Nebel', '2002-10-10', N'Midfielder', 76, 8, N'Germany', 0),
(N'Jonathan', N'Burkardt', '2000-07-11', N'Forward', 76, 29, N'Germany', 0),
(N'Armindo', N'Sieb', '2003-02-17', N'Forward', 76, 11, N'Germany', 0),
(N'Karim', N'Onisiwo', '1992-03-17', N'Forward', 76, 9, N'Austria', 0),
(N'Nelson', N'Weiper', '2005-03-17', N'Forward', 76, 44, N'Germany', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Patrick', N'Drewes', '1993-02-04', N'Goalkeeper', 77, 27, N'Germany', 0),
(N'Timo', N'Horn', '1993-05-12', N'Goalkeeper', 77, 1, N'Germany', 0),
(N'Ivan', N'Ordets', '1992-07-08', N'Defender', 77, 20, N'Ukraine', 0),
(N'Jakov', N'Medi?', '1998-09-07', N'Defender', 77, 13, N'Croatia', 0),
(N'Erhan', N'Ma?ovi?', '1998-11-22', N'Defender', 77, 4, N'Serbia', 0),
(N'Noah', N'Loosli', '1997-01-23', N'Defender', 77, 15, N'Switzerland', 0),
(N'Bernardo', N'Fernandes', '1995-05-14', N'Defender', 77, 5, N'Brazil', 0),
(N'Maximilian', N'Wittek', '1995-08-21', N'Defender', 77, 32, N'Germany', 0),
(N'Felix', N'Passlack', '1998-05-29', N'Defender', 77, 15, N'Germany', 0),
(N'Cristian', N'Gamboa', '1989-10-24', N'Defender', 77, 2, N'Costa Rica', 0),
(N'Anthony', N'Losilla', '1986-03-10', N'Midfielder', 77, 8, N'France', 0),
(N'Ibrahima', N'Sissoko', '1997-10-27', N'Midfielder', 77, 6, N'France', 0),
(N'Dani', N'de Wit', '1998-01-28', N'Midfielder', 77, 10, N'Netherlands', 0),
(N'Matus', N'Bero', '1995-09-06', N'Midfielder', 77, 19, N'Slovakia', 0),
(N'Lukas', N'Daschner', '1998-10-01', N'Midfielder', 77, 28, N'Germany', 0),
(N'Koji', N'Miyoshi', '1997-03-26', N'Midfielder', 77, 11, N'Japan', 0),
(N'Philipp', N'Hofmann', '1993-03-30', N'Forward', 77, 33, N'Germany', 0),
(N'Myron', N'Boadu', '2001-01-14', N'Forward', 77, 9, N'Netherlands', 0),
(N'Moritz', N'Broschinski', '2000-09-23', N'Forward', 77, 29, N'Germany', 0),
(N'Gerrit', N'Holtmann', '1995-03-25', N'Forward', 77, 17, N'Philippines', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Nikola', N'Vasilj', '1995-12-02', N'Goalkeeper', 78, 22, N'Bosnia', 0),
(N'Ben', N'Voll', '2000-12-09', N'Goalkeeper', 78, 28, N'Germany', 0),
(N'Eric', N'Smith', '1997-01-08', N'Defender', 78, 8, N'Sweden', 0),
(N'Hauke', N'Wahl', '1994-04-15', N'Defender', 78, 5, N'Germany', 0),
(N'Karol', N'Mets', '1993-05-16', N'Defender', 78, 3, N'Estonia', 0),
(N'David', N'Nemeth', '2001-03-18', N'Defender', 78, 4, N'Austria', 0),
(N'Philipp', N'Treu', '2000-12-03', N'Defender', 78, 23, N'Germany', 0),
(N'Lars', N'Ritzka', '1998-05-07', N'Defender', 78, 21, N'Germany', 0),
(N'Manolis', N'Saliakas', '1996-09-12', N'Defender', 78, 2, N'Greece', 0),
(N'Fin', N'Stevens', '2003-04-10', N'Defender', 78, 14, N'Wales', 0),
(N'Jackson', N'Irvine', '1993-03-07', N'Midfielder', 78, 7, N'Australia', 0),
(N'Connor', N'Metcalfe', '1999-11-05', N'Midfielder', 78, 24, N'Australia', 0),
(N'Robert', N'Wagner', '2003-07-14', N'Midfielder', 78, 16, N'Germany', 0),
(N'Carlo', N'Boukhalfa', '1999-05-03', N'Midfielder', 78, 19, N'Germany', 0),
(N'Scott', N'Banks', '2001-09-26', N'Midfielder', 78, 17, N'Scotland', 0),
(N'Oladapo', N'Afolayan', '1997-09-11', N'Forward', 78, 11, N'England', 0),
(N'Johannes', N'Eggestein', '1998-05-08', N'Forward', 78, 9, N'Germany', 0),
(N'Morgan', N'Guilavogui', '1998-03-10', N'Forward', 78, 10, N'Guinea', 0),
(N'Elias', N'Saad', '1999-12-27', N'Forward', 78, 26, N'Tunisia', 0),
(N'Andreas', N'Albers', '1990-03-23', N'Forward', 78, 19, N'Denmark', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Timon', N'Weiner', '1999-01-18', N'Goalkeeper', 79, 1, N'Germany', 0),
(N'Thomas', N'D?hne', '1994-01-04', N'Goalkeeper', 79, 21, N'Germany', 0),
(N'Patrick', N'Erras', '1995-01-21', N'Defender', 79, 4, N'Germany', 0),
(N'Carl', N'Johansson', '1994-05-23', N'Defender', 79, 5, N'Sweden', 0),
(N'Colin', N'Kleine-Bekel', '2003-01-24', N'Defender', 79, 34, N'Germany', 0),
(N'Max', N'Geschwill', '2001-07-07', N'Defender', 79, 14, N'Germany', 0),
(N'Timo', N'Becker', '1997-03-25', N'Defender', 79, 17, N'Germany', 0),
(N'Marco', N'Komenda', '1996-11-26', N'Defender', 79, 3, N'Germany', 0),
(N'Dominick', N'Drexler', '1990-05-26', N'Midfielder', 79, 24, N'Germany', 0),
(N'Lewis', N'Holtby', '1990-09-18', N'Midfielder', 79, 10, N'Germany', 0),
(N'Magnus', N'Knudsen', '2001-06-15', N'Midfielder', 79, 6, N'Norway', 0),
(N'Armin', N'Gigovi?', '2002-04-06', N'Midfielder', 79, 37, N'Bosnia', 0),
(N'Finn', N'Porath', '1997-02-23', N'Midfielder', 79, 27, N'Germany', 0),
(N'Nicolai', N'Remberg', '2000-06-19', N'Midfielder', 79, 22, N'Germany', 0),
(N'Steven', N'Skrzybski', '1992-11-18', N'Forward', 79, 7, N'Germany', 0),
(N'Shuto', N'Machino', '1999-09-30', N'Forward', 79, 13, N'Japan', 0),
(N'Alexander', N'Bernhardsson', '1998-09-08', N'Forward', 79, 11, N'Sweden', 0),
(N'Fiete', N'Arp', '2000-01-06', N'Forward', 79, 20, N'Germany', 0),
(N'Benedikt', N'Pichler', '1997-07-20', N'Forward', 79, 9, N'Austria', 0),
(N'Phil', N'Harres', '2002-03-25', N'Forward', 79, 29, N'Germany', 0);















INSERT INTO Team (Name, City, Champ_ID, FoundedYear, ShortName)
VALUES 
(N'Paris Saint-Germain', N'Paris', 5, 1970, N'PSG'),
(N'AS Monaco', N'Monaco', 5, 1924, N'ASM'),
(N'Olympique de Marseille', N'Marseille', 5, 1899, N'OM'),
(N'Lille OSC', N'Lille', 5, 1944, N'LOSC'),
(N'Olympique Lyonnais', N'Lyon', 5, 1950, N'OL'),
(N'RC Lens', N'Lens', 5, 1906, N'RCL'),
(N'OGC Nice', N'Nice', 5, 1904, N'OGCN'),
(N'Stade Rennais FC', N'Rennes', 5, 1901, N'SRFC'),
(N'Stade de Reims', N'Reims', 5, 1931, N'SDR'),
(N'RC Strasbourg Alsace', N'Strasbourg', 5, 1906, N'RCSA'),
(N'Montpellier HSC', N'Montpellier', 5, 1974, N'MHSC'),
(N'Toulouse FC', N'Toulouse', 5, 1970, N'TFC'),
(N'Stade Brestois 29', N'Brest', 5, 1950, N'SB29'),
(N'FC Nantes', N'Nantes', 5, 1943, N'FCN'),
(N'Le Havre AC', N'Le Havre', 5, 1872, N'HAC'),
(N'AS Saint-?tienne', N'Saint-?tienne', 5, 1933, N'ASSE'),
(N'AJ Auxerre', N'Auxerre', 5, 1905, N'AJA'),
(N'Angers SCO', N'Angers', 5, 1919, N'SCO');

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Gianluigi', N'Donnarumma', '1999-02-25', N'Goalkeeper', 80, 1, N'Italy', 0),
(N'Matvey', N'Safonov', '1999-02-25', N'Goalkeeper', 80, 39, N'Russia', 0),
(N'Marquinhos', N'Ao?s', '1994-05-14', N'Defender', 80, 5, N'Brazil', 0),
(N'Lucas', N'Beraldo', '2003-11-24', N'Defender', 80, 35, N'Brazil', 0),
(N'Willian', N'Pacho', '2001-10-16', N'Defender', 80, 51, N'Ecuador', 0),
(N'Milan', N'?kriniar', '1995-02-11', N'Defender', 80, 37, N'Slovakia', 0),
(N'Lucas', N'Hern?ndez', '1996-02-14', N'Defender', 80, 21, N'France', 0),
(N'Nuno', N'Mendes', '2002-06-19', N'Defender', 80, 25, N'Portugal', 0),
(N'Achraf', N'Hakimi', '1998-11-04', N'Defender', 80, 2, N'Morocco', 0),
(N'Vitinha', N'Ferreira', '2000-02-13', N'Midfielder', 80, 17, N'Portugal', 0),
(N'Jo?o', N'Neves', '2004-09-27', N'Midfielder', 80, 87, N'Portugal', 0),
(N'Warren', N'Za?re-Emery', '2006-03-08', N'Midfielder', 80, 33, N'France', 0),
(N'Fabian', N'Ruiz', '1996-04-03', N'Midfielder', 80, 8, N'Spain', 0),
(N'Kang-in', N'Lee', '2001-02-19', N'Midfielder', 80, 19, N'South Korea', 0),
(N'Ousmane', N'Demb?l?', '1997-05-15', N'Forward', 80, 10, N'France', 0),
(N'Bradley', N'Barcola', '2002-09-02', N'Forward', 80, 29, N'France', 0),
(N'Gon?alo', N'Ramos', '2001-06-20', N'Forward', 80, 9, N'Portugal', 0),
(N'Randal', N'Kolo Muani', '1998-12-05', N'Forward', 80, 23, N'France', 0),
(N'Marco', N'Asensio', '1996-01-21', N'Forward', 80, 11, N'Spain', 0),
(N'D?sir?', N'Dou?', '2005-06-03', N'Forward', 80, 14, N'France', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Philipp', N'K?hn', '1998-04-02', N'Goalkeeper', 81, 16, N'Switzerland', 0),
(N'Rados?aw', N' Majecki', '1999-11-16', N'Goalkeeper', 81, 1, N'Poland', 0),
(N'Thilo', N'Kehrer', '1996-09-21', N'Defender', 81, 5, N'Germany', 0),
(N'Mohammed', N'Salisu', '1999-04-17', N'Defender', 81, 22, N'Ghana', 0),
(N'Wilfried', N'Singo', '2000-12-25', N'Defender', 81, 17, N'Ivory Coast', 0),
(N'Christian', N'Mawissa', '2005-04-18', N'Defender', 81, 13, N'France', 0),
(N'Caio', N'Henrique', '1997-07-31', N'Defender', 81, 12, N'Brazil', 0),
(N'Kassoum', N'Ouattara', '2004-10-14', N'Defender', 81, 20, N'France', 0),
(N'Vanderson', N'de Oliveira', '2001-06-21', N'Defender', 81, 2, N'Brazil', 0),
(N'Jordan', N'Teze', '1999-09-30', N'Defender', 81, 4, N'Netherlands', 0),
(N'Denis', N'Zakaria', '1996-11-20', N'Midfielder', 81, 6, N'Switzerland', 0),
(N'Lamine', N'Camara', '2004-01-01', N'Midfielder', 81, 15, N'Senegal', 0),
(N'Soungoutou', N'Magassa', '2003-10-08', N'Midfielder', 81, 88, N'France', 0),
(N'Aleksandr', N'Golovin', '1996-05-30', N'Midfielder', 81, 10, N'Russia', 0),
(N'Maghnes', N'Akliouche', '2002-02-25', N'Midfielder', 81, 11, N'France', 0),
(N'Eliesse', N'Ben Seghir', '2005-02-16', N'Midfielder', 81, 7, N'Morocco', 0),
(N'Takumi', N'Minamino', '1995-01-16', N'Forward', 81, 18, N'Japan', 0),
(N'Breel', N'Embolo', '1997-02-14', N'Forward', 81, 36, N'Switzerland', 0),
(N'Folarin', N'Balogun', '2001-07-03', N'Forward', 81, 9, N'USA', 0),
(N'George', N'Ilenikhena', '2006-08-16', N'Forward', 81, 21, N'Nigeria', 0);


INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Geronimo', N'Rulli', '1992-05-20', N'Goalkeeper', 82, 1, N'Argentina', 0),
(N'Jeffrey', N'de Lange', '1998-04-01', N'Goalkeeper', 82, 12, N'Netherlands', 0),
(N'Leonardo', N'Balerdi', '1999-01-26', N'Defender', 82, 5, N'Argentina', 0),
(N'Derek', N'Cornelius', '1997-11-25', N'Defender', 82, 13, N'Canada', 0),
(N'Lilian', N'Brassier', '1999-11-02', N'Defender', 82, 20, N'France', 0),
(N'Bamo', N'Me?t?', '2001-12-03', N'Defender', 82, 18, N'Ivory Coast', 0),
(N'Quentin', N'Merlin', '2002-05-16', N'Defender', 82, 3, N'France', 0),
(N'Ulisses', N'Garcia', '1996-01-11', N'Defender', 82, 6, N'Switzerland', 0),
(N'Michael', N'Murillo', '1996-02-11', N'Defender', 82, 62, N'Panama', 0),
(N'Pierre-Emile', N'H?jbjerg', '1995-08-05', N'Midfielder', 82, 23, N'Denmark', 0),
(N'Adrien', N'Rabiot', '1995-04-03', N'Midfielder', 82, 25, N'France', 0),
(N'Isma?l', N'Kon?', '2002-06-16', N'Midfielder', 82, 51, N'Canada', 0),
(N'Valentin', N'Rongier', '1994-12-07', N'Midfielder', 82, 21, N'France', 0),
(N'Amine', N'Harit', '1997-06-18', N'Midfielder', 82, 11, N'Morocco', 0),
(N'Mason', N'Greenwood', '2001-10-01', N'Forward', 82, 10, N'England', 0),
(N'Luis', N'Henrique', '2001-12-14', N'Forward', 82, 44, N'Brazil', 0),
(N'Jonathan', N'Rowe', '2003-04-30', N'Forward', 82, 17, N'England', 0),
(N'Elye', N'Wahi', '2003-01-02', N'Forward', 82, 9, N'France', 0),
(N'Neal', N'Maupay', '1996-08-14', N'Forward', 82, 32, N'France', 0),
(N'Valent?n', N'Carboni', '2005-03-05', N'Forward', 82, 7, N'Argentina', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Lucas', N'Chevalier', '2001-11-06', N'Goalkeeper', 83, 30, N'France', 0),
(N'Vito', N'Mannone', '1988-03-02', N'Goalkeeper', 83, 1, N'Italy', 0),
(N'Bafod?', N'Diakit?', '2001-01-06', N'Defender', 83, 18, N'France', 0),
(N'Alexsandro', N'Ribeiro', '1999-08-09', N'Defender', 83, 4, N'Brazil', 0),
(N'A?ssa', N'Mandi', '1991-10-22', N'Defender', 83, 2, N'Algeria', 0),
(N'Samuel', N'Umtiti', '1993-11-14', N'Defender', 83, 23, N'France', 0),
(N'Gabriel', N'Gudmundsson', '1999-04-29', N'Defender', 83, 5, N'Sweden', 0),
(N'Tiago', N'Santos', '2002-07-23', N'Defender', 83, 22, N'Portugal', 0),
(N'Thomas', N'Meunier', '1991-09-12', N'Defender', 83, 12, N'Belgium', 0),
(N'Benjamin', N'Andr?', '1990-08-03', N'Midfielder', 83, 21, N'France', 0),
(N'Angel', N'Gomes', '2000-08-31', N'Midfielder', 83, 8, N'England', 0),
(N'Andr?', N'Gomes', '1993-07-30', N'Midfielder', 83, 26, N'Portugal', 0),
(N'Hakon', N'Haraldsson', '2003-01-28', N'Midfielder', 83, 7, N'Iceland', 0),
(N'Ngal''ayel', N'Mukau', '2004-11-03', N'Midfielder', 83, 20, N'DR Congo', 0),
(N'Edon', N'Zhegrova', '1999-03-31', N'Forward', 83, 23, N'Kosovo', 0),
(N'Remy', N'Cabella', '1990-03-08', N'Forward', 83, 10, N'France', 0),
(N'Osame', N'Sahraoui', '2001-06-11', N'Forward', 83, 11, N'Norway', 0),
(N'Jonathan', N'David', '2000-01-14', N'Forward', 83, 9, N'Canada', 0),
(N'Mohamed', N'Bayo', '1998-06-04', N'Forward', 83, 27, N'Guinea', 0),
(N'Matias', N'Fernandez-Pardo', '2005-02-03', N'Forward', 83, 19, N'Belgium', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Lucas', N'Perri', '1997-12-10', N'Goalkeeper', 84, 1, N'Brazil', 0),
(N'Anthony', N'Lopes', '1990-10-01', N'Goalkeeper', 84, 23, N'Portugal', 0),
(N'Moussa', N'Niakhat?', '1996-03-08', N'Defender', 84, 19, N'Senegal', 0),
(N'Duje', N'?aleta-Car', '1996-09-17', N'Defender', 84, 55, N'Croatia', 0),
(N'Nicol?s', N'Tagliafico', '1992-08-31', N'Defender', 84, 3, N'Argentina', 0),
(N'Abner', N'Vin?cius', '2000-05-27', N'Defender', 84, 20, N'Brazil', 0),
(N'Clinton', N'Mata', '1992-11-07', N'Defender', 84, 22, N'Angola', 0),
(N'Ainsley', N'Maitland-Niles', '1997-08-29', N'Defender', 84, 15, N'England', 0),
(N'Sa?d', N'Benrahma', '1995-08-10', N'Midfielder', 84, 17, N'Algeria', 0),
(N'Nemanja', N'Mati?', '1988-08-01', N'Midfielder', 84, 31, N'Serbia', 0),
(N'Maxence', N'Caqueret', '2000-02-15', N'Midfielder', 84, 6, N'France', 0),
(N'Corentin', N'Tolisso', '1994-08-03', N'Midfielder', 84, 8, N'France', 0),
(N'Jordan', N'Veretout', '1993-03-01', N'Midfielder', 84, 7, N'France', 0),
(N'Tanner', N'Tessmann', '2001-09-24', N'Midfielder', 84, 4, N'USA', 0),
(N'Rayan', N'Cherki', '2003-08-17', N'Forward', 84, 18, N'France', 0),
(N'Ernest', N'Nuamah', '2003-11-01', N'Forward', 84, 37, N'Ghana', 0),
(N'Wilfried', N'Zaha', '1992-11-10', N'Forward', 84, 12, N'Ivory Coast', 0),
(N'Malick', N'Fofana', '2005-03-31', N'Forward', 84, 11, N'Belgium', 0),
(N'Alexandre', N'Lacazette', '1991-05-28', N'Forward', 84, 10, N'France', 0),
(N'Georges', N'Mikautadze', '2000-10-31', N'Forward', 84, 69, N'Georgia', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Brice', N'Samba', '1994-04-25', N'Goalkeeper', 85, 30, N'France', 0),
(N'Herv?', N'Koffi', '1996-10-16', N'Goalkeeper', 85, 1, N'Burkina Faso', 0),
(N'Kevin', N'Danso', '1998-09-19', N'Defender', 85, 4, N'Austria', 0),
(N'Facundo', N'Medina', '1999-05-27', N'Defender', 85, 14, N'Argentina', 0),
(N'Abdukodir', N'Khusanov', '2004-02-29', N'Defender', 85, 24, N'Uzbekistan', 0),
(N'Jonathan', N'Gradit', '1992-11-24', N'Defender', 85, 24, N'France', 0),
(N'Malang', N'Sarr', '1999-01-23', N'Defender', 85, 20, N'France', 0),
(N'Przemys?aw', N'Frankowski', '1995-04-12', N'Defender', 85, 29, N'Poland', 0),
(N'Jhoanner', N'Ch?vez', '2002-04-25', N'Defender', 85, 13, N'Ecuador', 0),
(N'Ruben', N'Aguilar', '1993-04-26', N'Defender', 85, 2, N'France', 0),
(N'Andy', N'Diarra', '1998-07-29', N'Midfielder', 85, 18, N'Senegal', 0),
(N'Nampalys', N'Mendy', '1992-06-23', N'Midfielder', 85, 26, N'Senegal', 0),
(N'Neil', N'El Aynaoui', '2001-07-02', N'Midfielder', 85, 6, N'Morocco', 0),
(N'Hamzat', N'Ojediran', '2003-11-14', N'Midfielder', 85, 15, N'Nigeria', 0),
(N'David', N'Pereira da Costa', '2001-01-05', N'Midfielder', 85, 10, N'Portugal', 0),
(N'Angelo', N'Fulgini', '1996-08-20', N'Midfielder', 85, 11, N'France', 0),
(N'Florian', N'Sotoca', '1990-10-25', N'Forward', 85, 7, N'France', 0),
(N'Wesley', N'Sa?d', '1995-04-19', N'Forward', 85, 22, N'France', 0),
(N'M''Bala', N'Nzola', '1996-08-18', N'Forward', 85, 8, N'Angola', 0),
(N'Mart?n', N'Satriano', '2001-02-20', N'Forward', 85, 36, N'Uruguay', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Marcin', N'Bu?ka', '1999-10-04', N'Goalkeeper', 86, 1, N'Poland', 0),
(N'Maxime', N'Dup?', '1993-03-04', N'Goalkeeper', 86, 31, N'France', 0),
(N'Dante', N'Bonfim', '1983-10-18', N'Defender', 86, 4, N'Brazil', 0),
(N'Mo?se', N'Bombito', '2000-03-30', N'Defender', 86, 64, N'Canada', 0),
(N'Mohamed', N'Abdelmonem', '1999-02-01', N'Defender', 86, 5, N'Egypt', 0),
(N'Mattia', N'Viti', '2002-01-24', N'Defender', 86, 15, N'Italy', 0),
(N'Melvin', N'Bard', '2000-11-06', N'Defender', 86, 26, N'France', 0),
(N'Jonathan', N'Clauss', '1992-09-25', N'Defender', 86, 92, N'France', 0),
(N'Ali', N'Abdi', '1993-12-20', N'Defender', 86, 2, N'Tunisia', 0),
(N'Youssouf', N'Ndayishimiye', '1998-10-27', N'Midfielder', 86, 55, N'Burundi', 0),
(N'Pablo', N'Rosario', '1997-01-07', N'Midfielder', 86, 8, N'Netherlands', 0),
(N'Tanguy', N'Ndomb?l?', '1996-12-28', N'Midfielder', 86, 22, N'France', 0),
(N'Hicham', N'Boudaoui', '1999-09-23', N'Midfielder', 86, 28, N'Algeria', 0),
(N'Morgan', N'Sanson', '1994-08-18', N'Midfielder', 86, 11, N'France', 0),
(N'Jeremie', N'Boga', '1997-01-18', N'Forward', 86, 7, N'Ivory Coast', 0),
(N'Sofiane', N'Diop', '2000-06-09', N'Forward', 86, 10, N'Morocco', 0),
(N'Mohamed-Ali', N'Cho', '2004-01-19', N'Forward', 86, 25, N'France', 0),
(N'Youssoufa', N'Moukoko', '2004-11-20', N'Forward', 86, 15, N'Germany', 0),
(N'Evann', N'Guessand', '2001-07-01', N'Forward', 86, 29, N'France', 0),
(N'Ga?tan', N'Laborde', '1994-05-03', N'Forward', 86, 24, N'France', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Steve', N'Mandanda', '1985-03-28', N'Goalkeeper', 87, 30, N'France', 0),
(N'Gauthier', N'Gallon', '1993-04-23', N'Goalkeeper', 87, 1, N'France', 0),
(N'Mikayil', N'Faye', '2004-07-14', N'Defender', 87, 15, N'Senegal', 0),
(N'Christopher', N'Wooh', '2001-09-18', N'Defender', 87, 4, N'Cameroon', 0),
(N'Leo', N'?stig?rd', '1999-11-28', N'Defender', 87, 55, N'Norway', 0),
(N'Alidu', N'Seidu', '2000-06-04', N'Defender', 87, 3, N'Ghana', 0),
(N'Adrien', N'Truffert', '2001-11-20', N'Defender', 87, 23, N'France', 0),
(N'Hans', N'Hateboer', '1994-01-09', N'Defender', 87, 33, N'Netherlands', 0),
(N'Lorenz', N'Assignon', '2000-06-22', N'Defender', 87, 22, N'France', 0),
(N'Azor', N'Matusiwa', '1998-04-28', N'Midfielder', 87, 6, N'Netherlands', 0),
(N'Baptiste', N'Santamaria', '1995-03-09', N'Midfielder', 87, 8, N'France', 0),
(N'Glen', N'Kamara', '1995-10-28', N'Midfielder', 87, 28, N'Finland', 0),
(N'Jordan', N'James', '2004-07-02', N'Midfielder', 87, 17, N'Wales', 0),
(N'Ludovic', N'Blas', '1997-12-31', N'Midfielder', 87, 11, N'France', 0),
(N'Albert', N'Gr?nb?k', '2001-05-23', N'Midfielder', 87, 7, N'Denmark', 0),
(N'Amine', N'Gouiri', '2000-02-16', N'Forward', 87, 10, N'Algeria', 0),
(N'Jota', N'Filipe', '1999-03-30', N'Forward', 87, 20, N'Portugal', 0),
(N'Arnaud', N'Kalimuendo', '2002-01-20', N'Forward', 87, 9, N'France', 0),
(N'Andr?s', N'G?mez', '2002-09-12', N'Forward', 87, 19, N'Colombia', 0),
(N'Henrik', N'Meister', '2003-11-17', N'Forward', 87, 34, N'Denmark', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Yehvann', N'Diouf', '1999-11-16', N'Goalkeeper', 88, 94, N'France', 0),
(N'Ludovic', N'Butelle', '1983-04-03', N'Goalkeeper', 88, 30, N'France', 0),
(N'Emmanuel', N'Agbadou', '1997-06-17', N'Defender', 88, 24, N'Ivory Coast', 0),
(N'Joseph', N'Okumu', '1997-05-22', N'Defender', 88, 2, N'Kenya', 0),
(N'C?dric', N'Kipr?', '1996-12-09', N'Defender', 88, 21, N'Ivory Coast', 0),
(N'Aur?lio', N'Buta', '1997-02-10', N'Defender', 88, 23, N'Portugal', 0),
(N'Sergio', N'Akieme', '1997-12-16', N'Defender', 88, 18, N'Spain', 0),
(N'Nuno', N'Sangui', '2005-09-02', N'Defender', 88, 92, N'Portugal', 0),
(N'Abdoul', N'Kon?', '2005-04-22', N'Defender', 88, 56, N'Ivory Coast', 0),
(N'Marshall', N'Munetsi', '1996-06-22', N'Midfielder', 88, 15, N'Zimbabwe', 0),
(N'Teddy', N'Teuma', '1993-10-30', N'Midfielder', 88, 10, N'Malta', 0),
(N'Valentin', N'Atangana', '2005-08-25', N'Midfielder', 88, 6, N'France', 0),
(N'Gabriel', N'Moscardo', '2005-09-28', N'Midfielder', 88, 19, N'Brazil', 0),
(N'Amadou', N'Kon?', '2005-05-14', N'Midfielder', 88, 8, N'Ivory Coast', 0),
(N'Reda', N'Khadra', '2001-07-04', N'Midfielder', 88, 14, N'Germany', 0),
(N'Junya', N'Ito', '1993-03-09', N'Forward', 88, 7, N'Japan', 0),
(N'Keito', N'Nakamura', '2000-07-28', N'Forward', 88, 17, N'Japan', 0),
(N'Oumar', N'Diakit?', '2003-12-20', N'Forward', 88, 22, N'Ivory Coast', 0),
(N'Mohamed', N'Daramy', '2002-01-07', N'Forward', 88, 11, N'Denmark', 0),
(N'Yaya', N'Fofana', '2004-06-12', N'Forward', 88, 14, N'Ivory Coast', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Djordje', N'Petrovi?', '1999-10-08', N'Goalkeeper', 89, 1, N'Serbia', 0),
(N'Karl-Johan', N'Johnsson', '1990-01-28', N'Goalkeeper', 89, 16, N'Sweden', 0),
(N'Abakar', N'Sylla', '2002-12-25', N'Defender', 89, 22, N'Ivory Coast', 0),
(N'Sa?dou', N'Sow', '2002-07-04', N'Defender', 89, 4, N'Guinea', 0),
(N'Mamadou', N'Sarr', '2005-08-29', N'Defender', 89, 29, N'France', 0),
(N'Gu?la', N'Dou?', '2002-10-17', N'Defender', 89, 2, N'Ivory Coast', 0),
(N'Caleb', N'Wiley', '2004-12-22', N'Defender', 89, 3, N'USA', 0),
(N'Marvin', N'Senaya', '2001-01-28', N'Defender', 89, 28, N'France', 0),
(N'Andrey', N'Santos', '2004-05-03', N'Midfielder', 89, 8, N'Brazil', 0),
(N'Isma?l', N'Doukour?', '2003-07-24', N'Midfielder', 89, 5, N'France', 0),
(N'Habib', N'Diarra', '2004-01-03', N'Midfielder', 89, 19, N'Senegal', 0),
(N'Sebastian', N'Nanasi', '2002-05-16', N'Midfielder', 89, 15, N'Sweden', 0),
(N'Felix', N'Lemar?chal', '2003-08-07', N'Midfielder', 89, 17, N'France', 0),
(N'Pape', N'Daouda Diong', '2006-06-15', N'Midfielder', 89, 18, N'Senegal', 0),
(N'Diego', N'Moreira', '2004-08-02', N'Forward', 89, 7, N'Portugal', 0),
(N'Dilane', N'Bakwa', '2002-08-26', N'Forward', 89, 11, N'France', 0),
(N'Emanuel', N'Emegha', '2003-02-11', N'Forward', 89, 10, N'Netherlands', 0),
(N'Sekou', N'Mara', '2002-07-30', N'Forward', 89, 9, N'France', 0),
(N'Oscar', N'Perea', '2005-09-27', N'Forward', 89, 20, N'Colombia', 0),
(N'Milo?', N'Lukovi?', '2005-11-18', N'Forward', 89, 25, N'Serbia', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Benjamin', N'Lecomte', '1991-04-26', N'Goalkeeper', 90, 40, N'France', 0),
(N'Dimitry', N'Bertaud', '1998-06-06', N'Goalkeeper', 90, 16, N'DR Congo', 0),
(N'Modibo', N'Sagnan', '1999-04-14', N'Defender', 90, 5, N'Mali', 0),
(N'Becir', N'Omeragic', '2002-01-20', N'Defender', 90, 27, N'Switzerland', 0),
(N'Christopher', N'Jullien', '1993-03-22', N'Defender', 90, 3, N'France', 0),
(N'Nikola', N'Maksimovic', '1991-11-25', N'Defender', 90, 19, N'Serbia', 0),
(N'Issiaga', N'Sylla', '1994-01-01', N'Defender', 90, 22, N'Guinea', 0),
(N'Falaye', N'Sacko', '1995-05-01', N'Defender', 90, 77, N'Mali', 0),
(N'Enzo', N'Tchato', '2002-11-23', N'Defender', 90, 29, N'Cameroon', 0),
(N'Teji', N'Savanier', '1991-12-22', N'Midfielder', 90, 11, N'France', 0),
(N'Jordan', N'Ferri', '1992-03-12', N'Midfielder', 90, 12, N'France', 0),
(N'Joris', N'Chotard', '2001-09-24', N'Midfielder', 90, 13, N'France', 0),
(N'Ribeiro', N'Nzingoula', '2005-11-25', N'Midfielder', 90, 15, N'France', 0),
(N'Khalil', N'Fayad', '2004-06-09', N'Midfielder', 90, 14, N'France', 0),
(N'Birama', N'Tour?', '1992-06-06', N'Midfielder', 90, 20, N'Mali', 0),
(N'Arnaud', N'Nordin', '1998-06-17', N'Forward', 90, 7, N'France', 0),
(N'Mousa', N'Al-Tamari', '1997-06-10', N'Forward', 90, 9, N'Jordan', 0),
(N'Akor', N'Adams', '2000-01-29', N'Forward', 90, 8, N'Nigeria', 0),
(N'Tanguy', N'Coulibaly', '2001-02-18', N'Forward', 90, 10, N'France', 0),
(N'Wahbi', N'Khazri', '1991-02-08', N'Forward', 90, 99, N'Tunisia', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Guillaume', N'Restes', '2005-03-11', N'Goalkeeper', 91, 50, N'France', 0),
(N'Alex', N'Dom?nguez', '1998-07-30', N'Goalkeeper', 91, 30, N'Spain', 0),
(N'Rasmus', N'Nicolaisen', '1997-03-16', N'Defender', 91, 2, N'Denmark', 0),
(N'Mark', N'McKenzie', '1999-02-25', N'Defender', 91, 4, N'USA', 0),
(N'Charlie', N'Cresswell', '2002-08-17', N'Defender', 91, 3, N'England', 0),
(N'Djibril', N'Sidib?', '1992-07-29', N'Defender', 91, 19, N'France', 0),
(N'Gabriel', N'Suazo', '1997-08-09', N'Defender', 91, 17, N'Chile', 0),
(N'Aron', N'D?nnum', '1998-04-20', N'Defender', 91, 15, N'Norway', 0),
(N'Warren', N'Kamanzi', '2000-11-11', N'Defender', 91, 12, N'Norway', 0),
(N'Cristian', N'C?sseres Jr.', '2000-01-20', N'Midfielder', 91, 8, N'Venezuela', 0),
(N'Vincent', N'Sierro', '1995-10-08', N'Midfielder', 91, 10, N'Switzerland', 0),
(N'Niklas', N'Schmidt', '1998-03-01', N'Midfielder', 91, 20, N'Germany', 0),
(N'Miha', N'Zajc', '1994-07-01', N'Midfielder', 91, 21, N'Slovenia', 0),
(N'Denis', N'Gendreau', '2002-05-23', N'Midfielder', 91, 23, N'France', 0),
(N'Shavy', N'Babicka', '2000-06-01', N'Forward', 91, 11, N'Gabon', 0),
(N'Zakaria', N'Aboukhlal', '2000-02-18', N'Forward', 91, 7, N'Morocco', 0),
(N'Yann', N'Gboho', '2001-01-14', N'Forward', 91, 13, N'France', 0),
(N'Frank', N'Magri', '1999-09-04', N'Forward', 91, 9, N'Cameroon', 0),
(N'Joshua', N'King', '1992-01-15', N'Forward', 91, 18, N'Norway', 0),
(N'Rafik', N'Messali', '2003-04-28', N'Forward', 91, 22, N'Algeria', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Marco', N'Bizot', '1991-03-10', N'Goalkeeper', 92, 40, N'Netherlands', 0),
(N'Gr?goire', N'Coudert', '1999-04-03', N'Goalkeeper', 92, 30, N'France', 0),
(N'Brendan', N'Chardonnet', '1994-12-22', N'Defender', 92, 5, N'France', 0),
(N'Julien', N'Le Cardinal', '1997-08-03', N'Defender', 92, 25, N'France', 0),
(N'Souma?la', N'Coulibaly', '2003-10-14', N'Defender', 92, 44, N'France', 0),
(N'Abdoulaye', N'Ndiaye', '2002-04-10', N'Defender', 82, 20, N'Senegal', 0),
(N'Massadio', N'Ha?dara', '1992-12-02', N'Defender', 92, 22, N'Mali', 0),
(N'Jordan', N'Amavi', '1994-03-09', N'Defender', 92, 23, N'France', 0),
(N'Kenny', N'Lala', '1991-10-03', N'Defender', 92, 27, N'France', 0),
(N'Luck', N'Zogb?', '2005-03-24', N'Defender', 92, 12, N'Ivory Coast', 0),
(N'Pierre', N'Lees-Melou', '1993-05-25', N'Midfielder', 92, 20, N'France', 0),
(N'Mahdi', N'Camara', '1998-06-30', N'Midfielder', 92, 45, N'France', 0),
(N'Hugo', N'Magnetti', '1998-05-30', N'Midfielder', 92, 8, N'France', 0),
(N'Edimilson', N'Fernandes', '1996-04-15', N'Midfielder', 92, 18, N'Switzerland', 0),
(N'Kamory', N'Doumbia', '2003-02-18', N'Midfielder', 92, 21, N'Mali', 0),
(N'Romain', N'Del Castillo', '1996-03-29', N'Forward', 92, 10, N'France', 0),
(N'Ibrahim', N'Salah', '2001-08-30', N'Forward', 92, 11, N'Morocco', 0),
(N'Mama', N'Bald?', '1995-11-06', N'Forward', 92, 14, N'Guinea-Bissau', 0),
(N'Ludovic', N'Ajorque', '1994-02-25', N'Forward', 92, 17, N'France', 0),
(N'Abdallah', N'Sima', '2001-06-17', N'Forward', 92, 19, N'Senegal', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Alban', N'Lafont', '1999-01-23', N'Goalkeeper', 93, 1, N'France', 0),
(N'Patrik', N'Carlgren', '1992-01-08', N'Goalkeeper', 93, 30, N'Sweden', 0),
(N'Jean-Charles', N'Castelletto', '1995-01-26', N'Defender', 93, 21, N'Cameroon', 0),
(N'Nathan', N'Z?z?', '2005-06-18', N'Defender', 93, 44, N'France', 0),
(N'Nicolas', N'Pallois', '1987-09-19', N'Defender', 93, 4, N'France', 0),
(N'Jean-K?vin', N'Duverne', '1997-07-12', N'Defender', 93, 3, N'Haiti', 0),
(N'Nicolas', N'Cozza', '1999-01-08', N'Defender', 93, 23, N'France', 0),
(N'Kelvin', N'Amian', '1998-02-08', N'Defender', 93, 2, N'France', 0),
(N'Marcus', N'Coco', '1996-06-24', N'Defender', 93, 11, N'France', 0),
(N'Pedro', N'Chirivella', '1997-05-23', N'Midfielder', 93, 5, N'Spain', 0),
(N'Douglas', N'Augusto', '1997-01-13', N'Midfielder', 93, 6, N'Brazil', 0),
(N'Johann', N'Lepenant', '2002-10-22', N'Midfielder', 93, 8, N'France', 0),
(N'Jean-Philippe', N'Gbamin', '1995-09-25', N'Midfielder', 93, 17, N'Ivory Coast', 0),
(N'Florent', N'Mollet', '1991-11-19', N'Midfielder', 93, 25, N'France', 0),
(N'Moses', N'Simon', '1995-07-12', N'Forward', 93, 27, N'Nigeria', 0),
(N'Sorba', N'Thomas', '1999-01-25', N'Forward', 93, 10, N'Wales', 0),
(N'Tino', N'Kadewere', '1996-01-05', N'Forward', 93, 15, N'Zimbabwe', 0),
(N'Matthis', N'Abline', '2003-03-28', N'Forward', 93, 39, N'France', 0),
(N'Mostafa', N'Mohamed', '1997-11-28', N'Forward', 93, 31, N'Egypt', 0),
(N'Ignatius', N'Ganago', '1999-02-16', N'Forward', 93, 7, N'Cameroon', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Arthur', N'Desmas', '1994-04-07', N'Goalkeeper', 94, 30, N'France', 0),
(N'Mathieu', N'Gorgelin', '1990-08-05', N'Goalkeeper', 94, 1, N'France', 0),
(N'Arouna', N'Sangante', '2002-04-12', N'Defender', 94, 93, N'Senegal', 0),
(N'?tienne', N'Youte Kinkoue', '2002-01-14', N'Defender', 94, 6, N'France', 0),
(N'Gautier', N'Lloris', '1995-07-18', N'Defender', 94, 4, N'France', 0),
(N'Oualid', N'El Hajjam', '1991-02-19', N'Defender', 94, 17, N'Morocco', 0),
(N'Christopher', N'Op?ri', '1997-04-29', N'Defender', 94, 27, N'Ivory Coast', 0),
(N'Lo?c', N'Nego', '1991-01-15', N'Defender', 94, 7, N'Hungary', 0),
(N'Yoann', N'Salmier', '1992-11-21', N'Defender', 94, 5, N'French Guiana', 0),
(N'Abdoulaye', N'Tour?', '1994-03-03', N'Midfielder', 94, 94, N'Guinea', 0),
(N'Oussama', N'Targhalline', '2002-05-20', N'Midfielder', 94, 5, N'Morocco', 0),
(N'Yassine', N'Kechta', '2002-02-25', N'Midfielder', 94, 28, N'Morocco', 0),
(N'Daler', N'Kuzyaev', '1993-01-15', N'Midfielder', 94, 14, N'Russia', 0),
(N'Rassoul', N'Ndiaye', '2001-12-11', N'Midfielder', 94, 25, N'Senegal', 0),
(N'Isma?l', N'Bouneb', '2006-06-07', N'Midfielder', 94, 19, N'France', 0),
(N'Ilyes', N'Housni', '2005-05-14', N'Forward', 94, 20, N'France', 0),
(N'Issa', N'Soumar?', '2000-10-10', N'Forward', 94, 45, N'Senegal', 0),
(N'Josu?', N'Casimir', '2001-09-24', N'Forward', 94, 23, N'Guadeloupe', 0),
(N'Emmanuel', N'Sabbi', '1997-12-24', N'Forward', 94, 11, N'USA', 0),
(N'Antoine', N'Joujou', '2003-03-12', N'Forward', 94, 29, N'France', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Gautier', N'Larsonneur', '1997-02-23', N'Goalkeeper', 95, 30, N'France', 0),
(N'Brice', N'Maubleu', '1989-12-01', N'Goalkeeper', 95, 1, N'France', 0),
(N'Yunis', N'Abdelhamid', '1987-09-28', N'Defender', 95, 5, N'Morocco', 0),
(N'Micka?l', N'Nad?', '1999-03-04', N'Defender', 95, 3, N'France', 0),
(N'Dylan', N'Batubinsika', '1996-02-15', N'Defender', 95, 21, N'DR Congo', 0),
(N'Anthony', N'Brian?on', '1994-11-28', N'Defender', 95, 23, N'France', 0),
(N'Pierre', N'Cornud', '1996-12-12', N'Defender', 95, 11, N'France', 0),
(N'Yvann', N'Ma?on', '1998-10-01', N'Defender', 95, 27, N'France', 0),
(N'Dennis', N'Appiah', '1992-06-09', N'Defender', 95, 8, N'France', 0),
(N'Pierre', N'Ekwah', '2002-01-15', N'Midfielder', 95, 4, N'France', 0),
(N'Florian', N'Tardieu', '1992-04-22', N'Midfielder', 95, 10, N'France', 0),
(N'Mathis', N'Amougou', '2006-01-18', N'Midfielder', 95, 20, N'France', 0),
(N'Benjamin', N'Bouchouari', '2001-11-13', N'Midfielder', 95, 6, N'Morocco', 0),
(N'A?men', N'Moueffek', '2001-04-09', N'Midfielder', 95, 29, N'Morocco', 0),
(N'Igor', N'Miladinovi?', '2003-06-08', N'Midfielder', 95, 15, N'Serbia', 0),
(N'Zuriko', N'Davitashvili', '2001-02-15', N'Forward', 95, 22, N'Georgia', 0),
(N'Mathieu', N'Cafaro', '1997-03-25', N'Forward', 95, 18, N'France', 0),
(N'Ben', N'Old', '2002-08-13', N'Forward', 95, 17, N'New Zealand', 0),
(N'Ibrahim', N'Sissoko', '1995-11-27', N'Forward', 95, 9, N'Mali', 0),
(N'Lucas', N'Stassin', '2004-11-29', N'Forward', 95, 32, N'Belgium', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Donovan', N'L?on', '1992-11-18', N'Goalkeeper', 96, 16, N'French Guiana', 0),
(N'Th?o', N'De Percin', '2001-02-02', N'Goalkeeper', 96, 40, N'France', 0),
(N'Jubal', N'Rocha', '1993-08-29', N'Defender', 96, 4, N'Brazil', 0),
(N'Gabriel', N'Osho', '1998-08-14', N'Defender', 96, 3, N'Nigeria', 0),
(N'Th?o', N'Pellenard', '1994-03-04', N'Defender', 96, 5, N'France', 0),
(N'Sinaly', N'Diomand?', '2001-04-09', N'Defender', 96, 20, N'Ivory Coast', 0),
(N'Gideon', N'Mensah', '1998-07-13', N'Defender', 96, 14, N'Ghana', 0),
(N'Ki-Jana', N'Hoever', '2002-01-18', N'Defender', 96, 88, N'Netherlands', 0),
(N'Paul', N'Joly', '2000-06-07', N'Defender', 96, 26, N'France', 0),
(N'Cl?ment', N'Akilpa', '1993-11-24', N'Defender', 96, 13, N'France', 0),
(N'Elisha', N'Owusu', '1997-11-07', N'Midfielder', 96, 42, N'Ghana', 0),
(N'K?vin', N'Danois', '2004-06-28', N'Midfielder', 96, 18, N'France', 0),
(N'Assane', N'Diouss?', '1997-09-20', N'Midfielder', 96, 10, N'Senegal', 0),
(N'Lasso', N'Coulibaly', '2002-02-19', N'Midfielder', 96, 21, N'Ivory Coast', 0),
(N'Hamed', N'Traor?', '2000-02-16', N'Midfielder', 96, 23, N'Ivory Coast', 0),
(N'Ga?tan', N'Perrin', '1996-06-07', N'Forward', 96, 19, N'France', 0),
(N'Lassine', N'Sinayoko', '1999-12-08', N'Forward', 96, 17, N'Mali', 0),
(N'Ado', N'Onaiwu', '1995-11-14', N'Forward', 96, 45, N'Japan', 0),
(N'Theoson', N'Siebatcheu', '1996-04-26', N'Forward', 96, 9, N'USA', 0),
(N'Eros', N'Maddy', '2001-02-05', N'Forward', 96, 11, N'Netherlands', 0);

INSERT INTO Player (Name, Surname, DateOfBirth, Position, Team_ID, ShirtNumber, Nationality, Goals)
VALUES 
(N'Yahia', N'Fofana', '2000-08-21', N'Goalkeeper', 97, 30, N'Ivory Coast', 0),
(N'Melvin', N'Zinga', '2002-03-16', N'Goalkeeper', 97, 16, N'France', 0),
(N'Abdoulaye', N'Bamba', '1990-04-25', N'Defender', 97, 25, N'Ivory Coast', 0),
(N'Jordan', N'Lefort', '1993-08-09', N'Defender', 97, 24, N'France', 0),
(N'Emmanuel', N'Biumla', '2005-05-08', N'Defender', 97, 4, N'France', 0),
(N'C?dric', N'Hountondji', '1994-01-19', N'Defender', 97, 21, N'Benin', 0),
(N'Jacques', N'Ekomi?', '2003-08-19', N'Defender', 97, 3, N'Gabon', 0),
(N'Florent', N'Hanin', '1990-02-04', N'Defender', 97, 26, N'France', 0),
(N'Lilian', N'Rao-Lisoa', '2000-06-16', N'Defender', 97, 15, N'France', 0),
(N'Carlens', N'Arcus', '1996-06-28', N'Defender', 97, 2, N'Haiti', 0),
(N'Jean-Eudes', N'Aholou', '1994-03-20', N'Midfielder', 97, 18, N'Ivory Coast', 0),
(N'Haris', N'Belkebla', '1994-01-28', N'Midfielder', 97, 93, N'Algeria', 0),
(N'Himad', N'Abdelli', '1999-11-17', N'Midfielder', 97, 10, N'Algeria', 0),
(N'Pierrick', N'Capelle', '1987-04-15', N'Midfielder', 97, 15, N'France', 0),
(N'Zinedine', N'Ould Khaled', '2000-01-14', N'Midfielder', 97, 7, N'France', 0),
(N'Jim', N'Allevinah', '1995-02-27', N'Forward', 97, 11, N'Gabon', 0),
(N'Farid', N'El Melali', '1997-05-05', N'Forward', 97, 28, N'Algeria', 0),
(N'Bamba', N'Dieng', '2000-03-23', N'Forward', 97, 9, N'Senegal', 0),
(N'Esteban', N'Lepaul', '2000-04-18', N'Forward', 97, 19, N'France', 0),
(N'Ibrahima', N'Niane', '1999-03-11', N'Forward', 97, 7, N'Senegal', 0);
























