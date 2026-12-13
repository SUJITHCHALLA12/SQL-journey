-- Lesson 7 - OUTER JOINs
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: List every movie title with its rating, keeping movies that have no box office row.
-- answer:
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
LEFT JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;

-- Task 2: Find the titles of movies that have NO box office row at all.
-- answer:
SELECT Movies.Title
FROM Movies
LEFT JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
WHERE BoxOffice.Movie_id IS NULL;

-- Task 3: List every movie title with its domestic sales, sorted by title A to Z, keeping unmatched movies.
-- answer:
SELECT Movies.Title, BoxOffice.Domestic_sales
FROM Movies
LEFT JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
ORDER BY Movies.Title ASC;

-- Task 4: List every box office row's movie id and rating with the movie title where one exists (protect the BoxOffice side).
-- answer:
SELECT BoxOffice.Movie_id, BoxOffice.Rating, Movies.Title
FROM Movies
RIGHT JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;

-- Task 5: List all movies and all box office rows together, keeping unmatched rows from both sides (title and rating).
-- answer:
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
FULL OUTER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;
