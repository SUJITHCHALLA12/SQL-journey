-- Lesson 1 - SELECT queries 101
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

-- Task 1: Show every column of every movie.
-- my answer (checked):
SELECT * FROM Movies;

-- Task 2: Show only the title and year of every movie.
-- my answer (checked):
SELECT Title, Year FROM Movies;

-- Task 3: Show only the title and director of every movie.
-- my answer (checked):
SELECT Title, Director FROM Movies;

-- Task 4: Show the director and year of every movie, director first.
-- answer:
SELECT Director, Year FROM Movies;

-- Task 5: Show the title, year and length of every movie.
-- answer:
SELECT Title, Year, Length_minutes FROM Movies;
