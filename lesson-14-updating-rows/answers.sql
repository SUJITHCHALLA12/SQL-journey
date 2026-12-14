-- Lesson 14 - Updating rows
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer updates, then SELECTs the updated row(s) last to prove the change.

-- Task 1: The length of the movie with Id 10 ('Up') was recorded wrong. Set its Length_minutes to 96. Then select its Id, title and length.
-- answer:
UPDATE Movies
SET Length_minutes = 96
WHERE Id = 10;
SELECT Id, Title, Length_minutes
FROM Movies
WHERE Id = 10;

-- Task 2: The rating of the movie with Movie_id 7 ('Cars') has been revised. Set its Rating in BoxOffice to 7.5. Then select the Movie_id and rating.
-- answer:
UPDATE BoxOffice
SET Rating = 7.5
WHERE Movie_id = 7;
SELECT Movie_id, Rating
FROM BoxOffice
WHERE Movie_id = 7;

-- Task 3: In one UPDATE, correct two columns of the movie with Id 8 ('Ratatouille'): set Year to 2007 and Length_minutes to 111. Then select its Id, title, year and length.
-- answer:
UPDATE Movies
SET Year = 2007, Length_minutes = 111
WHERE Id = 8;
SELECT Id, Title, Year, Length_minutes
FROM Movies
WHERE Id = 8;

-- Task 4: 'WALL-E' (Movie_id 9) earned 5,000,000 more in domestic sales. Increase its Domestic_sales by 5000000 using an expression based on the current value. Then select the Movie_id and domestic sales.
-- answer:
UPDATE BoxOffice
SET Domestic_sales = Domestic_sales + 5000000
WHERE Movie_id = 9;
SELECT Movie_id, Domestic_sales
FROM BoxOffice
WHERE Movie_id = 9;

-- Task 5: A remaster adds 2 minutes to each of the movies with Id 1, 2 and 3. Increase Length_minutes by 2 for those three movies in one UPDATE. Then select their Id, title and length in Id order.
-- answer:
UPDATE Movies
SET Length_minutes = Length_minutes + 2
WHERE Id IN (1, 2, 3);
SELECT Id, Title, Length_minutes
FROM Movies
WHERE Id IN (1, 2, 3)
ORDER BY Id ASC;

-- Task 6: Using a subquery to find the movie, increase the BoxOffice Rating of the movie titled 'Up' by 0.1. Then select the movie's title together with its new rating.
-- answer:
UPDATE BoxOffice
SET Rating = Rating + 0.1
WHERE Movie_id = (SELECT Id FROM Movies WHERE Title = 'Up');
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
JOIN BoxOffice ON Movies.Id = BoxOffice.Movie_id
WHERE Movies.Title = 'Up';
