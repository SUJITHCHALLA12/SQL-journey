# Lesson 14 - Updating rows

INSERT adds rows; UPDATE changes rows that are already there. It is the statement you reach for when a value was typed wrong, a rating gets revised, or sales figures move. The shape has three parts - which table, what to set, and which rows - and that last part, the WHERE clause, is where all the danger lives.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The basic shape

```sql
UPDATE Movies
SET Length_minutes = 96
WHERE Id = 10;
```

`UPDATE` names the table, `SET` lists the new values, and `WHERE` picks the rows to change - using exactly the same conditions you already know from SELECT. Only rows matching the WHERE clause are touched; every other row keeps its old values.

### Updating several columns at once

SET takes a comma-separated list, so one statement can fix multiple columns of the same rows:

```sql
UPDATE Movies
SET Year = 2007, Length_minutes = 111
WHERE Id = 8;
```

All assignments in one UPDATE see the row as it was before the statement, so the order of assignments does not matter.

### Expressions in SET

The new value does not have to be a constant. It can be computed from the row's current values, which is how you adjust a number instead of replacing it:

```sql
UPDATE BoxOffice
SET Domestic_sales = Domestic_sales + 5000000
WHERE Movie_id = 9;
```

The right-hand side reads the old value, adds to it, and stores the result. The same trick works for text: `Title = Title || ' (director''s cut)'` appends to the existing title.

### WHERE decides how many rows change

WHERE can match one row, many rows, or - if the condition matches nothing - zero rows, which is not an error, just a no-op:

```sql
UPDATE Movies
SET Length_minutes = Length_minutes + 2
WHERE Id IN (1, 2, 3);
```

Every row the condition matches gets the update, so a loose condition changes more than you planned. A good habit: run the same WHERE clause in a SELECT first and check exactly which rows come back before you UPDATE them.

### The WHERE-less update

Leave WHERE out entirely and the update applies to **every row in the table**:

```sql
UPDATE Movies
SET Director = 'Unknown';
-- every single movie now has director 'Unknown'
```

That is occasionally what you want (resetting a column), but far more often it is a forgotten WHERE clause destroying data. There is no undo button in plain SQL - the old values are gone.

### Updating with a subquery

The WHERE condition can itself contain a query, so rows are chosen by data in another table:

```sql
UPDATE BoxOffice
SET Rating = Rating + 0.1
WHERE Movie_id = (SELECT Id FROM Movies WHERE Title = 'Up');
```

The subquery in parentheses runs first and supplies the value the outer UPDATE compares against. With `IN (SELECT ...)` instead of `=`, the update can target every row whose key appears in the subquery's results.

### Common mistakes

- **Forgetting WHERE** - the classic. Every row in the table gets the new value. Re-read the statement before running it.
- **Updating the wrong rows** - a condition like `WHERE Director = 'John Lasseter'` matches four movies, not one. Preview with SELECT using the same WHERE clause.
- **Expecting the old value back** - UPDATE overwrites in place. If you might need the original, SELECT it (or copy the row) before changing it.
- **Wrong quotes** - text values need single quotes in SET just like everywhere else: `SET Director = 'Pete Docter'`, not double quotes.
- **Setting a column to itself by accident** - `SET Year = Year` runs fine and changes nothing; the expression you meant was probably `Year = Year + 1`.

## Tasks

For every task, update the row(s) and then SELECT the updated row(s) to prove the change - the SELECT is the last statement.

1. The length of the movie with Id 10 ('Up') was recorded wrong. Set its Length_minutes to 96. Then select its Id, title and length.
2. The rating of the movie with Movie_id 7 ('Cars') has been revised. Set its Rating in BoxOffice to 7.5. Then select the Movie_id and rating.
3. In one UPDATE, correct two columns of the movie with Id 8 ('Ratatouille'): set Year to 2007 and Length_minutes to 111. Then select its Id, title, year and length.
4. 'WALL-E' (Movie_id 9) earned 5,000,000 more in domestic sales. Increase its Domestic_sales by 5000000 using an expression based on the current value. Then select the Movie_id and domestic sales.
5. A remaster adds 2 minutes to each of the movies with Id 1, 2 and 3. Increase Length_minutes by 2 for those three movies in one UPDATE. Then select their Id, title and length in Id order.
6. Using a subquery to find the movie, increase the BoxOffice Rating of the movie titled 'Up' by 0.1. Then select the movie's title together with its new rating.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-14-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
