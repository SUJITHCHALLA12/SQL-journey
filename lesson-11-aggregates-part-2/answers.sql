-- Lesson 11 - Queries with aggregates (Part 2)
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: For each director, count how many movies they have made.
-- answer:
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
GROUP BY Director;

-- Task 2: For each year, count how many movies were released and find the average length of those movies.
-- answer:
SELECT Year, COUNT(*) AS Movies_released,
       AVG(Length_minutes) AS Average_length
FROM Movies
GROUP BY Year;

-- Task 3: Find the directors who have made more than one movie, showing each director and their movie count.
-- answer:
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
GROUP BY Director
HAVING COUNT(*) > 1;

-- Task 4: For each director, find the total length in minutes of all their movies, longest total first.
-- answer:
SELECT Director, SUM(Length_minutes) AS Total_minutes
FROM Movies
GROUP BY Director
ORDER BY Total_minutes DESC;

-- Task 5: Considering only movies released after 2000, find the directors with more than one such movie, busiest first.
-- answer:
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
WHERE Year > 2000
GROUP BY Director
HAVING COUNT(*) > 1
ORDER BY Movies_made DESC;

-- Task 6: Group the box office rows by rating and show the average domestic sales for each rating, keeping only ratings whose average domestic sales are over 100000000.
-- answer:
SELECT Rating, AVG(Domestic_sales) AS Average_domestic_sales
FROM BoxOffice
GROUP BY Rating
HAVING AVG(Domestic_sales) > 100000000;
