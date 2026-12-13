-- Lesson 4 - Filtering and sorting query results
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Find the 5 newest movies (title and year).
-- answer:
SELECT Title, Year FROM Movies
ORDER BY Year DESC
LIMIT 5;

-- Task 2: Find the 5 longest movies (title and length).
-- answer:
SELECT Title, Length_minutes FROM Movies
ORDER BY Length_minutes DESC
LIMIT 5;

-- Task 3: List the distinct directors, sorted A to Z.
-- answer:
SELECT DISTINCT Director FROM Movies
ORDER BY Director ASC;

-- Task 4: Find the 3 shortest movies (title and length).
-- answer:
SELECT Title, Length_minutes FROM Movies
ORDER BY Length_minutes ASC
LIMIT 3;

-- Task 5: Show the second page of movies by year, newest first, 5 per page (title and year).
-- answer:
SELECT Title, Year FROM Movies
ORDER BY Year DESC
LIMIT 5 OFFSET 5;

-- Task 6: List the distinct release years, newest first.
-- answer:
SELECT DISTINCT Year FROM Movies
ORDER BY Year DESC;
