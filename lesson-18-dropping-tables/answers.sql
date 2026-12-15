-- Lesson 18 - Dropping tables
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer makes the structure change, then SELECTs last to prove it (final SELECT is non-empty).

-- Task 1: Create a table Scratch with columns Id (INTEGER, primary key) and Note (TEXT). Insert one row: (1, 'temporary'). Drop the Scratch table. Then list the names of all tables from sqlite_master where type is 'table', in name order.
-- answer:
CREATE TABLE Scratch (Id INTEGER PRIMARY KEY, Note TEXT);
INSERT INTO Scratch VALUES (1, 'temporary');
DROP TABLE Scratch;
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name ASC;

-- Task 2: Drop the table OldReviews if it exists (it does not - this should be a safe no-op). Then list the names of all tables from sqlite_master where type is 'table', in name order.
-- answer:
DROP TABLE IF EXISTS OldReviews;
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name ASC;

-- Task 3: Create a table Archive with columns Id (INTEGER, primary key) and Title (TEXT). Insert one row: (1, 'Toy Story'). Drop Archive, then create it again with columns Id (INTEGER, primary key), Title (TEXT) and Archived_on (TEXT). Insert one row: (1, 'Toy Story', '2026-12-16'). Then select all columns from Archive.
-- answer:
CREATE TABLE Archive (Id INTEGER PRIMARY KEY, Title TEXT);
INSERT INTO Archive VALUES (1, 'Toy Story');
DROP TABLE Archive;
CREATE TABLE Archive (Id INTEGER PRIMARY KEY, Title TEXT, Archived_on TEXT);
INSERT INTO Archive VALUES (1, 'Toy Story', '2026-12-16');
SELECT * FROM Archive;

-- Task 4: Drop the Boxoffice table. Then select Title from Movies for the movie with Id 1, to prove Movies is untouched.
-- answer:
DROP TABLE Boxoffice;
SELECT Title FROM Movies WHERE Id = 1;

-- Task 5: Create two tables: TempA with columns Id (INTEGER, primary key) and Note (TEXT), and TempB with the same columns. Insert one row into each: (1, 'a') and (1, 'b'). Drop both tables. Then list the names of all tables from sqlite_master where type is 'table', in name order.
-- answer:
CREATE TABLE TempA (Id INTEGER PRIMARY KEY, Note TEXT);
CREATE TABLE TempB (Id INTEGER PRIMARY KEY, Note TEXT);
INSERT INTO TempA VALUES (1, 'a');
INSERT INTO TempB VALUES (1, 'b');
DROP TABLE TempA;
DROP TABLE TempB;
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name ASC;

-- Task 6: Drop the Movies table if it exists, then drop it if it exists a second time (the second drop is a safe no-op). Then select Movie_id and Rating from Boxoffice for the row with Movie_id 1.
-- answer:
DROP TABLE IF EXISTS Movies;
DROP TABLE IF EXISTS Movies;
SELECT Movie_id, Rating FROM Boxoffice WHERE Movie_id = 1;
