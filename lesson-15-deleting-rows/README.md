# Lesson 15 - Deleting rows

INSERT adds rows and UPDATE changes them; DELETE removes rows from a table entirely. It is the most destructive of the three - a deleted row is gone, with no undo in plain SQL - so the WHERE clause that picks which rows go deserves the same care as in UPDATE, and then some.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The basic shape

```sql
DELETE FROM Movies
WHERE Id = 11;
```

`DELETE FROM` names the table, and `WHERE` picks the rows to remove, using the same conditions as SELECT. Note there is no column list: DELETE always removes whole rows, never individual values. To clear a single value but keep the row, that is an UPDATE setting the column to NULL.

### WHERE decides how many rows go

WHERE can match one row, many rows, or zero rows (a harmless no-op):

```sql
DELETE FROM Movies
WHERE Id IN (2, 4);
```

Every matching row is removed. Because there is no undo, a good habit is to run the same WHERE clause in a SELECT first and check exactly which rows come back - those are the rows you are about to lose.

### The WHERE-less delete

Leave WHERE out and **every row in the table is deleted**:

```sql
DELETE FROM Movies;
-- the table still exists, but it is now empty
```

This is occasionally intentional (clearing a scratch table), but far more often it is a forgotten WHERE clause wiping real data. Re-read the statement before running it.

### DELETE vs DROP vs TRUNCATE

These three sound similar but do different things:

- `DELETE FROM Movies WHERE ...` removes the matching rows. The table and its structure remain, and you can be selective with WHERE.
- `TRUNCATE TABLE Movies` empties the whole table in one go (faster than a WHERE-less DELETE in most databases, and usually cannot be rolled back). SQLite does not have TRUNCATE; a WHERE-less DELETE is its equivalent.
- `DROP TABLE Movies` removes the table itself - structure, rows, everything. Afterwards the table does not exist at all until you CREATE it again.

Rule of thumb: DELETE for some rows, TRUNCATE (or WHERE-less DELETE) for all rows but keep the table, DROP only when the table itself should stop existing.

### Deleting with a subquery

The WHERE condition can contain a query, so rows are chosen by data in another table:

```sql
DELETE FROM BoxOffice
WHERE Movie_id = (SELECT Id FROM Movies WHERE Title = 'Cars');
```

With `IN (SELECT ...)` the delete can target every row whose key appears in the subquery's results - for example, removing every movie whose box office rating falls below a threshold:

```sql
DELETE FROM Movies
WHERE Id IN (SELECT Movie_id FROM BoxOffice WHERE Rating < 7.5);
```

### Common mistakes

- **Forgetting WHERE** - the classic disaster. The whole table is emptied. Preview with SELECT using the same WHERE clause first.
- **Deleting more than planned** - a condition like `WHERE Director = 'John Lasseter'` matches four movies, not one. Check the row count with SELECT before deleting.
- **Expecting an undo** - DELETE is permanent in plain SQL. If you might need the rows, SELECT (or copy) them somewhere first.
- **Trying to delete one column** - `DELETE Title FROM Movies` is not valid. DELETE removes rows; use UPDATE ... SET column = NULL to clear a value.
- **Deleting from the wrong table** - removing a movie from Movies leaves its BoxOffice row behind as an orphan unless you delete that too (or foreign keys with ON DELETE CASCADE do it for you).

## Tasks

For every task, delete the row(s) and then SELECT to prove what remains - the SELECT is the last statement and must return at least one row.

1. Remove the movie with Id 11 ('Monsters University') from Movies. Then select Id and Title for Ids 10 and 11 in Id order to prove only Id 10 remains.
2. Remove the BoxOffice row with Movie_id 7 ('Cars'). Then select Movie_id and Rating for Movie_ids 6, 7 and 8 in Movie_id order to prove 7 is gone.
3. In one DELETE, remove the movies with Id 2 and Id 4. Then select Id and Title for Ids 1 to 5 in Id order to prove 2 and 4 are gone.
4. Remove Brad Bird movies released before 2007 (Director = 'Brad Bird' AND Year < 2007). Then select Id, Title and Year of the remaining Brad Bird movies in Id order.
5. Using a subquery to find the movie, delete the BoxOffice row for the movie titled 'Cars'. Then select title and rating for movie Ids 6, 7 and 8 (joining Movies and BoxOffice) in Id order to prove 'Cars' no longer appears.
6. Using an IN subquery, delete every movie whose BoxOffice Rating is below 7.5. Then select Id and Title for Ids 1 to 11 in Id order to show which movies remain.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-15-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
