-- Lesson 5 - Simple SELECT queries (review)
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Find movies released after 2005 (title and year), newest first.
-- answer:
SELECT Title, Year FROM Movies
WHERE Year > 2005
ORDER BY Year DESC;

-- Task 2: Find the single longest movie released before 2000 (title and length).
-- answer:
SELECT Title, Length_minutes FROM Movies
WHERE Year < 2000
ORDER BY Length_minutes DESC
LIMIT 1;

-- Task 3: Find Brad Bird's movies (title and year), oldest first.
-- answer:
SELECT Title, Year FROM Movies
WHERE Director = 'Brad Bird'
ORDER BY Year ASC;

-- Task 4: Find movies with 'Story' in the title (title and year), oldest first.
-- answer:
SELECT Title, Year FROM Movies
WHERE Title LIKE '%Story%'
ORDER BY Year ASC;

-- Task 5: Find the 3 shortest movies released in 2010 or later (title, year and length).
-- answer:
SELECT Title, Year, Length_minutes FROM Movies
WHERE Year >= 2010
ORDER BY Length_minutes ASC
LIMIT 3;
