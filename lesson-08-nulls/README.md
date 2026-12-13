# Lesson 8 - A short note on NULLs

NULL is SQL's marker for missing or unknown data. It is not zero, not an empty string, and not false - and that difference changes how comparisons behave.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### What NULL means

A NULL says 'no value here' - the director is not recorded, the rating has not come in yet. Because the value is unknown, any ordinary comparison against it cannot be true or false; the result is itself unknown, and WHERE only keeps rows where the condition is true. That is why Director = NULL never matches anything, not even rows whose director is NULL.

```sql
-- This returns nothing, ever:
SELECT Title FROM Movies
WHERE Director = NULL;
```

### Testing for NULL correctly

The dedicated tests are IS NULL and IS NOT NULL. Use IS NULL to find the gaps in your data and IS NOT NULL to insist on complete records before applying further conditions.

```sql
SELECT Title FROM Movies
WHERE Director IS NULL;
```

```sql
SELECT Title FROM Movies
WHERE Director IS NOT NULL;
```

### Substituting a fallback with COALESCE

COALESCE takes a list of values and returns the first one that is not NULL. It is the standard way to display a friendly fallback - an unknown director shown as 'Unknown' - without changing the stored data.

```sql
SELECT Title,
       COALESCE(Director, 'Unknown') AS Director_name
FROM Movies;
```

## Tasks

1. Find the titles of movies whose director is not recorded.
2. Find the titles of movies whose director is recorded.
3. Find the movie ids of box office rows whose rating is missing.
4. Find titles of movies with a recorded length over 100 minutes.
5. Show every title with its director, displaying 'Unknown' when the director is missing.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-08-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
