# Lesson 4 - Filtering and sorting query results

So far results came back in whatever order the database felt like. This lesson adds control over the shape of the output: removing duplicates, sorting rows, and taking only a slice of the result.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### Removing duplicates with DISTINCT

DISTINCT collapses repeated values so each one appears once. Applied to a single column it answers questions like 'which directors appear in this table at all?' Applied to several columns, it keeps unique combinations of those columns.

```sql
SELECT DISTINCT Director
FROM Movies;
```

### Sorting with ORDER BY

ORDER BY sorts the result by one or more columns. ASC is ascending (smallest first, A to Z) and is the default; DESC reverses it. Text sorts alphabetically and numbers sort by value. Without ORDER BY, row order is never guaranteed, so always sort when order matters.

```sql
SELECT Title, Year
FROM Movies
ORDER BY Year DESC;
```

### Taking a slice: LIMIT and OFFSET

LIMIT caps how many rows come back - perfect for 'top 5' questions. OFFSET skips that many rows before starting, which is how paging works: page one is LIMIT 5, page two is LIMIT 5 OFFSET 5, and so on. OFFSET only makes sense together with ORDER BY, because skipping rows from an unsorted result skips an unpredictable set.

```sql
SELECT Title, Year
FROM Movies
ORDER BY Year DESC
LIMIT 5 OFFSET 5;
```

## Tasks

1. Find the 5 newest movies (title and year).
2. Find the 5 longest movies (title and length).
3. List the distinct directors, sorted A to Z.
4. Find the 3 shortest movies (title and length).
5. Show the second page of movies by year, newest first, 5 per page (title and year).
6. List the distinct release years, newest first.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-04-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
