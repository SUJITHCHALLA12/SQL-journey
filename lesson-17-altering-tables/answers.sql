-- Lesson 17 - Altering tables
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer makes the structure change, then SELECTs last to prove it (final SELECT is non-empty).

-- Task 1: Add a column Genre (TEXT) to Movies. Set the Genre of the movie with Id 1 to 'Animation'. Then select Title and Genre for the movie with Id 1.
-- answer:
ALTER TABLE Movies ADD COLUMN Genre TEXT;
UPDATE Movies SET Genre = 'Animation' WHERE Id = 1;
SELECT Title, Genre FROM Movies WHERE Id = 1;

-- Task 2: Add a column Language (TEXT) to Movies with DEFAULT 'English'. Then select Title and Language for the movies with Id 1 and Id 5, in Id order.
-- answer:
ALTER TABLE Movies ADD COLUMN Language TEXT DEFAULT 'English';
SELECT Title, Language FROM Movies WHERE Id IN (1, 5) ORDER BY Id ASC;

-- Task 3: Rename the Movies column Length_minutes to Runtime_minutes. Then select Title and Runtime_minutes for the movie with Id 10.
-- answer:
ALTER TABLE Movies RENAME COLUMN Length_minutes TO Runtime_minutes;
SELECT Title, Runtime_minutes FROM Movies WHERE Id = 10;

-- Task 4: Create a table Studios with columns Id (INTEGER, primary key) and Name (TEXT). Insert one row: (1, 'Pixar'). Add a column Founded (INTEGER) to Studios, set Founded to 1986 for Id 1, then select all columns from Studios.
-- answer:
CREATE TABLE Studios (Id INTEGER PRIMARY KEY, Name TEXT);
INSERT INTO Studios VALUES (1, 'Pixar');
ALTER TABLE Studios ADD COLUMN Founded INTEGER;
UPDATE Studios SET Founded = 1986 WHERE Id = 1;
SELECT * FROM Studios;

-- Task 5: Create a table Reviews with columns Id (INTEGER, primary key), Movie_id (INTEGER), Comment (TEXT) and Temp_note (TEXT). Insert one row: (1, 9, 'A classic', 'draft'). Drop the Temp_note column, then select all columns from Reviews.
-- answer:
CREATE TABLE Reviews (Id INTEGER PRIMARY KEY, Movie_id INTEGER, Comment TEXT, Temp_note TEXT);
INSERT INTO Reviews VALUES (1, 9, 'A classic', 'draft');
ALTER TABLE Reviews DROP COLUMN Temp_note;
SELECT * FROM Reviews;

-- Task 6: Create a table Watchlist with columns Movie_id (INTEGER, primary key) and Note (TEXT). Insert one row: (10, 'rewatch'). Rename the table to MyWatchlist, then select all columns from MyWatchlist.
-- answer:
CREATE TABLE Watchlist (Movie_id INTEGER PRIMARY KEY, Note TEXT);
INSERT INTO Watchlist VALUES (10, 'rewatch');
ALTER TABLE Watchlist RENAME TO MyWatchlist;
SELECT * FROM MyWatchlist;
