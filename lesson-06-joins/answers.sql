-- Lesson 6 - Multi-table queries with JOINs
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Show each movie's title with its domestic sales.
-- answer:
SELECT Movies.Title, BoxOffice.Domestic_sales
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;

-- Task 2: Show the title and rating of movies rated above 8.
-- answer:
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
WHERE BoxOffice.Rating > 8;

-- Task 3: Show title and international sales, biggest international sales first.
-- answer:
SELECT Movies.Title, BoxOffice.International_sales
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
ORDER BY BoxOffice.International_sales DESC;

-- Task 4: Show title and domestic sales for movies that earned over 200 million domestically.
-- answer:
SELECT Movies.Title, BoxOffice.Domestic_sales
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
WHERE BoxOffice.Domestic_sales > 200000000;

-- Task 5: Show director, title and rating for movies rated 8.5 or higher, best rating first.
-- answer:
SELECT Movies.Director, Movies.Title, BoxOffice.Rating
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
WHERE BoxOffice.Rating >= 8.5
ORDER BY BoxOffice.Rating DESC;
