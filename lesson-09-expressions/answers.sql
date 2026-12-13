-- Lesson 9 - Queries with expressions
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Show each title with its length converted to hours.
-- answer:
SELECT Title,
       Length_minutes / 60.0 AS Length_hours
FROM Movies;

-- Task 2: Show each title with its total sales (domestic plus international).
-- answer:
SELECT Movies.Title,
       BoxOffice.Domestic_sales + BoxOffice.International_sales AS Total_sales
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;

-- Task 3: Show a label for each movie in the form 'Title (Year)'.
-- answer:
SELECT Title || ' (' || Year || ')' AS Label
FROM Movies;

-- Task 4: Find titles of movies longer than 2 hours, expressing the condition in hours.
-- answer:
SELECT Title FROM Movies
WHERE Length_minutes / 60.0 > 2;

-- Task 5: Show each title with its domestic sales expressed in millions.
-- answer:
SELECT Movies.Title,
       BoxOffice.Domestic_sales / 1000000.0 AS Domestic_millions
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;
