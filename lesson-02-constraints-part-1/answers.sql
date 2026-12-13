-- Lesson 2 - Queries with constraints (Part 1)
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Find the titles of movies released in 2000 or later.
-- my answer (checked):
SELECT Title FROM Movies
WHERE Year >= 2000;

-- Task 2: Find the titles of movies directed by John Lasseter.
-- my answer (checked):
SELECT Title FROM Movies
WHERE Director = 'John Lasseter';

-- Task 3: Find the titles of movies longer than 120 minutes and released in 2010 or earlier.
-- my answer (checked):
SELECT Title FROM Movies
WHERE Length_minutes > 120 AND Year <= 2010;

-- Task 4: Find the titles of movies NOT directed by Andrew Stanton.
-- answer:
SELECT Title FROM Movies
WHERE Director != 'Andrew Stanton';

-- Task 5: Find the titles of movies released between 2000 and 2010, including both years.
-- answer:
SELECT Title FROM Movies
WHERE Year BETWEEN 2000 AND 2010;

-- Task 6: Find the titles of movies released in 1995, 1999 or 2003.
-- answer:
SELECT Title FROM Movies
WHERE Year IN (1995, 1999, 2003);
