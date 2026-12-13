-- Lesson 8 - A short note on NULLs
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Find the titles of movies whose director is not recorded.
-- answer:
SELECT Title FROM Movies
WHERE Director IS NULL;

-- Task 2: Find the titles of movies whose director is recorded.
-- answer:
SELECT Title FROM Movies
WHERE Director IS NOT NULL;

-- Task 3: Find the movie ids of box office rows whose rating is missing.
-- answer:
SELECT Movie_id FROM BoxOffice
WHERE Rating IS NULL;

-- Task 4: Find titles of movies with a recorded length over 100 minutes.
-- answer:
SELECT Title FROM Movies
WHERE Length_minutes IS NOT NULL
  AND Length_minutes > 100;

-- Task 5: Show every title with its director, displaying 'Unknown' when the director is missing.
-- answer:
SELECT Title,
       COALESCE(Director, 'Unknown') AS Director_name
FROM Movies;
