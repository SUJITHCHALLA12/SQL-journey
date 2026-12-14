-- Lesson 13 - Inserting rows
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer inserts, then SELECTs the new row(s) last to prove they landed.

-- Task 1: Insert a new movie with Id 101, title 'Inside Out', director 'Pete Docter', year 2015 and length 95 minutes, naming every column. Then select the new row.
-- answer:
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
VALUES (101, 'Inside Out', 'Pete Docter', 2015, 95);
SELECT Id, Title, Director, Year, Length_minutes
FROM Movies
WHERE Id = 101;

-- Task 2: Insert a new movie with Id 102, title 'Coco', director 'Lee Unkrich', year 2017 and length 105 minutes, without naming the columns (positional values). Then select the new row.
-- answer:
INSERT INTO Movies
VALUES (102, 'Coco', 'Lee Unkrich', 2017, 105);
SELECT Id, Title, Director, Year, Length_minutes
FROM Movies
WHERE Id = 102;

-- Task 3: In a single INSERT statement, add two movies: Id 103, 'Onward', 'Dan Scanlon', 2020, 102 minutes; and Id 104, 'Luca', 'Enrico Casarosa', 2021, 95 minutes. Then select both new rows in Id order.
-- answer:
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
VALUES (103, 'Onward', 'Dan Scanlon', 2020, 102),
       (104, 'Luca', 'Enrico Casarosa', 2021, 95);
SELECT Id, Title, Director, Year, Length_minutes
FROM Movies
WHERE Id IN (103, 104)
ORDER BY Id ASC;

-- Task 4: Insert a movie with only Id 105, title 'Soul' and director 'Pete Docter', leaving Year and Length_minutes out so they become NULL. Then select the new row.
-- answer:
INSERT INTO Movies (Id, Title, Director)
VALUES (105, 'Soul', 'Pete Docter');
SELECT Id, Title, Director, Year, Length_minutes
FROM Movies
WHERE Id = 105;

-- Task 5: Insert the movie Id 101, 'Inside Out', 'Pete Docter', 2015, 95 minutes, then insert its BoxOffice row: movie 101, rating 8.1, domestic sales 356461711, international sales 501547979. Then select the movie's title together with its rating.
-- answer:
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
VALUES (101, 'Inside Out', 'Pete Docter', 2015, 95);
INSERT INTO BoxOffice (Movie_id, Rating, Domestic_sales, International_sales)
VALUES (101, 8.1, 356461711, 501547979);
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
JOIN BoxOffice ON Movies.Id = BoxOffice.Movie_id
WHERE Movies.Id = 101;

-- Task 6: Using INSERT INTO ... SELECT, add a re-release of the movie with Id 1: new Id 201 (Id + 200), title with ' (re-release)' appended, same director and length, year 2026. Then select the new row.
-- answer:
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
SELECT Id + 200, Title || ' (re-release)', Director, 2026, Length_minutes
FROM Movies
WHERE Id = 1;
SELECT Id, Title, Director, Year, Length_minutes
FROM Movies
WHERE Id = 201;
