-- Lesson 16 - Creating tables
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer creates a table, inserts row(s), then SELECTs last to prove it (final SELECT is non-empty).

-- Task 1: Create a table Directors with columns Id (INTEGER, primary key), Name (TEXT) and Country (TEXT). Insert one row: (1, 'John Lasseter', 'USA'). Then select all columns from Directors.
-- answer:
CREATE TABLE Directors (
  Id INTEGER PRIMARY KEY,
  Name TEXT,
  Country TEXT
);
INSERT INTO Directors VALUES (1, 'John Lasseter', 'USA');
SELECT * FROM Directors;

-- Task 2: Create a table Genres with columns Id (INTEGER, primary key) and Name (TEXT, NOT NULL and UNIQUE). Insert one row: (1, 'Animation'). Then select all columns from Genres.
-- answer:
CREATE TABLE Genres (
  Id INTEGER PRIMARY KEY,
  Name TEXT NOT NULL UNIQUE
);
INSERT INTO Genres VALUES (1, 'Animation');
SELECT * FROM Genres;

-- Task 3: Create a table Watchlist with columns Movie_id (INTEGER, primary key), Priority (INTEGER with DEFAULT 3) and Note (TEXT). Insert Movie_id 10 with Note 'rewatch', leaving Priority out so the default fills it in. Then select all columns from Watchlist.
-- answer:
CREATE TABLE Watchlist (
  Movie_id INTEGER PRIMARY KEY,
  Priority INTEGER DEFAULT 3,
  Note TEXT
);
INSERT INTO Watchlist (Movie_id, Note) VALUES (10, 'rewatch');
SELECT * FROM Watchlist;

-- Task 4: Using IF NOT EXISTS, create a table Reviews with columns Id (INTEGER, primary key), Movie_id (INTEGER, NOT NULL), Rating (REAL) and Comment (TEXT). Insert one row: (1, 9, 9.5, 'A classic'). Then select all columns from Reviews.
-- answer:
CREATE TABLE IF NOT EXISTS Reviews (
  Id INTEGER PRIMARY KEY,
  Movie_id INTEGER NOT NULL,
  Rating REAL,
  Comment TEXT
);
INSERT INTO Reviews VALUES (1, 9, 9.5, 'A classic');
SELECT * FROM Reviews;

-- Task 5: Create a table Studios with columns Id (INTEGER, primary key), Name (TEXT, NOT NULL), Founded (INTEGER) and Headquarters (TEXT). Insert two rows: (1, 'Pixar', 1986, 'Emeryville') and (2, 'Studio Ghibli', 1985, 'Tokyo'). Then select all columns from Studios in Id order.
-- answer:
CREATE TABLE Studios (
  Id INTEGER PRIMARY KEY,
  Name TEXT NOT NULL,
  Founded INTEGER,
  Headquarters TEXT
);
INSERT INTO Studios VALUES (1, 'Pixar', 1986, 'Emeryville');
INSERT INTO Studios VALUES (2, 'Studio Ghibli', 1985, 'Tokyo');
SELECT * FROM Studios ORDER BY Id ASC;

-- Task 6: Create a table MovieTags with columns Movie_id (INTEGER) and Tag (TEXT), with a composite primary key on (Movie_id, Tag). Insert two rows: (1, 'family') and (1, 'classic'). Then select all columns from MovieTags ordered by Movie_id, then Tag.
-- answer:
CREATE TABLE MovieTags (
  Movie_id INTEGER,
  Tag TEXT,
  PRIMARY KEY (Movie_id, Tag)
);
INSERT INTO MovieTags VALUES (1, 'family');
INSERT INTO MovieTags VALUES (1, 'classic');
SELECT * FROM MovieTags ORDER BY Movie_id ASC, Tag ASC;
