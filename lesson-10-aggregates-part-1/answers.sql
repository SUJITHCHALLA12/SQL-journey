-- Lesson 10 - Queries with aggregates (Part 1)
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Count how many movies are in the table.
-- answer:
SELECT COUNT(*) FROM Movies;

-- Task 2: Count how many movies have a director recorded.
-- answer:
SELECT COUNT(Director) FROM Movies;

-- Task 3: Find the average movie length in minutes.
-- answer:
SELECT AVG(Length_minutes) FROM Movies;

-- Task 4: Find the longest and shortest movie lengths in one query.
-- answer:
SELECT MAX(Length_minutes) AS Longest,
       MIN(Length_minutes) AS Shortest
FROM Movies;

-- Task 5: Find the total domestic sales across all box office rows.
-- answer:
SELECT SUM(Domestic_sales) FROM BoxOffice;

-- Task 6: Count how many movies were released after 2000.
-- answer:
SELECT COUNT(*) FROM Movies
WHERE Year > 2000;
