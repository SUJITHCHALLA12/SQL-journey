-- Lesson XX - <Topic>
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer ends with a SELECT returning at least one row (mutations
-- SELECT last to prove the change landed). Validate with:
--   python3 scripts/validate_lessons.py

-- Task 1: <task in one line>
-- answer:
SELECT Title, Year
FROM Movies;

-- Task 2: <mutation example — change first, SELECT last>
-- answer:
UPDATE Movies
SET Year = 1996
WHERE Id = 1;
SELECT Title, Year
FROM Movies
WHERE Id = 1;
