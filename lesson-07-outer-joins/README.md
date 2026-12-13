# Lesson 7 - OUTER JOINs

INNER JOIN hides rows that find no partner. Outer joins keep them, filling the missing side with NULL. That one change turns joins into a tool for finding gaps in your data, not just combining it.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### LEFT, RIGHT and FULL

A LEFT JOIN keeps every row from the left table (the one after FROM) whether or not it matches; unmatched right-side columns come back as NULL. A RIGHT JOIN is the mirror image, protecting the right table's rows. A FULL OUTER JOIN protects both sides, keeping every row from each table. In practice LEFT JOIN is the workhorse - you can always swap table order instead of reaching for RIGHT.

```sql
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
LEFT JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;
```

### NULLs are the evidence

In an outer join result, NULL does not mean broken data - it means 'no partner was found for this row'. That makes the anti-join pattern possible: LEFT JOIN, then filter to rows where the right table's key IS NULL, and you have listed exactly the records with no match.

```sql
SELECT Movies.Title
FROM Movies
LEFT JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
WHERE BoxOffice.Movie_id IS NULL;
```

### Choosing the right join

Ask one question: should unmatched rows survive? If the report must list every movie, ratings or not, use LEFT JOIN. If only complete records count, INNER JOIN is correct and simpler. The row-count difference between the two on the same data tells you how many records are incomplete.

## Tasks

1. List every movie title with its rating, keeping movies that have no box office row.
2. Find the titles of movies that have NO box office row at all.
3. List every movie title with its domestic sales, sorted by title A to Z, keeping unmatched movies.
4. List every box office row's movie id and rating with the movie title where one exists (protect the BoxOffice side).
5. List all movies and all box office rows together, keeping unmatched rows from both sides (title and rating).

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-07-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
