-- Lesson 15 - Deleting rows
-- Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).
-- Every answer deletes, then SELECTs last to prove what remains (final SELECT is non-empty).

-- Task 1: Remove the movie with Id 11 ('Monsters University') from Movies. Then select Id and Title for Ids 10 and 11 in Id order to prove only Id 10 remains.
-- answer:
DELETE FROM Movies
WHERE Id = 11;
SELECT Id, Title
FROM Movies
WHERE Id IN (10, 11)
ORDER BY Id ASC;

-- Task 2: Remove the BoxOffice row with Movie_id 7 ('Cars'). Then select Movie_id and Rating for Movie_ids 6, 7 and 8 in Movie_id order to prove 7 is gone.
-- answer:
DELETE FROM BoxOffice
WHERE Movie_id = 7;
SELECT Movie_id, Rating
FROM BoxOffice
WHERE Movie_id IN (6, 7, 8)
ORDER BY Movie_id ASC;

-- Task 3: In one DELETE, remove the movies with Id 2 and Id 4. Then select Id and Title for Ids 1 to 5 in Id order to prove 2 and 4 are gone.
-- answer:
DELETE FROM Movies
WHERE Id IN (2, 4);
SELECT Id, Title
FROM Movies
WHERE Id IN (1, 2, 3, 4, 5)
ORDER BY Id ASC;

-- Task 4: Remove Brad Bird movies released before 2007 (Director = 'Brad Bird' AND Year < 2007). Then select Id, Title and Year of the remaining Brad Bird movies in Id order.
-- answer:
DELETE FROM Movies
WHERE Director = 'Brad Bird' AND Year < 2007;
SELECT Id, Title, Year
FROM Movies
WHERE Director = 'Brad Bird'
ORDER BY Id ASC;

-- Task 5: Using a subquery to find the movie, delete the BoxOffice row for the movie titled 'Cars'. Then select title and rating for movie Ids 6, 7 and 8 (joining Movies and BoxOffice) in Id order to prove 'Cars' no longer appears.
-- answer:
DELETE FROM BoxOffice
WHERE Movie_id = (SELECT Id FROM Movies WHERE Title = 'Cars');
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
JOIN BoxOffice ON Movies.Id = BoxOffice.Movie_id
WHERE Movies.Id IN (6, 7, 8)
ORDER BY Movies.Id ASC;

-- Task 6: Using an IN subquery, delete every movie whose BoxOffice Rating is below 7.5. Then select Id and Title for Ids 1 to 11 in Id order to show which movies remain.
-- answer:
DELETE FROM Movies
WHERE Id IN (SELECT Movie_id FROM BoxOffice WHERE Rating < 7.5);
SELECT Id, Title
FROM Movies
WHERE Id IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11)
ORDER BY Id ASC;
