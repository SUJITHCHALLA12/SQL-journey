-- Lesson 3 - Queries with constraints (Part 2)
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Find the titles of movies whose title contains 'Toy Story'.
-- my answer (checked):
SELECT Title FROM Movies
WHERE Title LIKE '%TOY Story%';

-- Task 2: Find the titles of movies released between 2000 and 2005, including both years.
-- my answer (checked):
SELECT Title FROM Movies
WHERE Year BETWEEN 2000 AND 2005;

-- Task 3: Find the titles of movies released in 2010, 2007 or 2011.
-- my answer (checked):
SELECT Title FROM Movies
WHERE Year IN (2010, 2007, 2011);

-- Task 4: Find the titles of movies whose title starts with the letter T.
-- answer:
SELECT Title FROM Movies
WHERE Title LIKE 'T%';

-- Task 5: Find the titles of movies whose title ends with the letter s.
-- answer:
SELECT Title FROM Movies
WHERE Title LIKE '%s';

-- Task 6: Find the titles of movies whose director's name contains 'son'.
-- answer:
SELECT Title FROM Movies
WHERE Director LIKE '%son%';
