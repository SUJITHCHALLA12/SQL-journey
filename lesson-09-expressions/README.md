# Lesson 9 - Queries with expressions

SELECT is not limited to stored columns - it can compute new values on the fly. Arithmetic, text building and renaming results with aliases all happen inside the query.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### Computing values in SELECT

Any arithmetic expression can appear in the column list: Length_minutes / 60.0 turns minutes into hours. Writing 60.0 instead of 60 matters in many databases, because dividing two integers can truncate to an integer and silently drop the fraction. The stored data is untouched; the computation exists only in the result.

```sql
SELECT Title,
       Length_minutes / 60.0 AS Length_hours
FROM Movies;
```

### Naming results with AS

AS gives a computed column a readable name. Without it, the column header is the raw expression text, which is ugly in reports and awkward to reference. Aliases are labels for the output - they do not rename anything in the table.

```sql
SELECT Title,
       Domestic_sales + International_sales AS Total_sales
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;
```

### Building text and filtering on expressions

Text can be glued together with the concatenation operator (|| in SQLite and PostgreSQL; MySQL uses the CONCAT function instead). Expressions also work inside WHERE, so you can filter on a computed value - movies longer than two hours, expressed directly in hours.

```sql
SELECT Title || ' (' || Year || ')' AS Label
FROM Movies;
```

```sql
SELECT Title FROM Movies
WHERE Length_minutes / 60.0 > 2;
```

## Tasks

1. Show each title with its length converted to hours.
2. Show each title with its total sales (domestic plus international).
3. Show a label for each movie in the form 'Title (Year)'.
4. Find titles of movies longer than 2 hours, expressing the condition in hours.
5. Show each title with its domestic sales expressed in millions.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-09-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
