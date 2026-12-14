-- Lesson 12 - Order of execution of a query
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Execution order: FROM/JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> LIMIT/OFFSET.

-- Task 1: Show each movie's title and its length in hours (Length_minutes divided by 60.0) aliased as Length_hours, longest first, using the alias in ORDER BY. Keep only the 5 longest.
-- answer:
SELECT Title, Length_minutes / 60.0 AS Length_hours
FROM Movies
ORDER BY Length_hours DESC
LIMIT 5;

-- Task 2: Considering only movies released after 2000, find each director's average movie length. The year filter must remove rows before grouping.
-- answer:
SELECT Director, AVG(Length_minutes) AS Average_length
FROM Movies
WHERE Year > 2000
GROUP BY Director;

-- Task 3: Group the box office rows by rating, keep only ratings with more than one movie, and show each rating with its movie count aliased as Movies_rated, most common rating first.
-- answer:
SELECT Rating, COUNT(*) AS Movies_rated
FROM BoxOffice
GROUP BY Rating
HAVING COUNT(*) > 1
ORDER BY Movies_rated DESC;

-- Task 4: Find the titles and lengths of the 3 longest movies released after 2000, longest first.
-- answer:
SELECT Title, Length_minutes
FROM Movies
WHERE Year > 2000
ORDER BY Length_minutes DESC
LIMIT 3;

-- Task 5: List each director once, in alphabetical order.
-- answer:
SELECT DISTINCT Director
FROM Movies
ORDER BY Director ASC;

-- Task 6: Considering only movies rated 8.0 or higher, find each director's total domestic sales aliased as Total_domestic, keep only directors whose total is over 200000000, richest first, top 3 only.
-- answer:
SELECT Director, SUM(Domestic_sales) AS Total_domestic
FROM Movies
JOIN BoxOffice ON Movies.Id = BoxOffice.Movie_id
WHERE Rating >= 8.0
GROUP BY Director
HAVING SUM(Domestic_sales) > 200000000
ORDER BY Total_domestic DESC
LIMIT 3;
