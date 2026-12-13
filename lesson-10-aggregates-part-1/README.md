# Lesson 10 - Queries with aggregates (Part 1)

Aggregate functions collapse many rows into one summary value: how many, how much in total, the average, the extremes. This part covers whole-table summaries; grouping those summaries per category comes next.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The five core aggregates

COUNT counts rows, SUM adds values up, AVG averages them, and MIN and MAX pick the smallest and largest. Each takes a column (or * for COUNT) and returns a single value for the whole set of rows the query touches. Combined with WHERE, the summary covers only the filtered rows.

```sql
SELECT COUNT(*) FROM Movies;
```

```sql
SELECT AVG(Length_minutes) FROM Movies;
```

```sql
SELECT COUNT(*) FROM Movies
WHERE Year > 2000;
```

### COUNT(*) versus COUNT(column)

This distinction matters as soon as NULLs exist. COUNT(*) counts every row, full stop. COUNT(Director) counts only rows where Director is not NULL. Comparing the two numbers instantly tells you how many records are incomplete. SUM and AVG likewise skip NULL values rather than treating them as zero.

```sql
SELECT COUNT(*) AS All_movies,
       COUNT(Director) AS With_director
FROM Movies;
```

### Several summaries at once

One query can return several aggregates side by side - longest and shortest movie in a single row, for example. The result is always one row for a whole-table aggregate, no matter how many rows went in.

```sql
SELECT MAX(Length_minutes) AS Longest,
       MIN(Length_minutes) AS Shortest
FROM Movies;
```

## Tasks

1. Count how many movies are in the table.
2. Count how many movies have a director recorded.
3. Find the average movie length in minutes.
4. Find the longest and shortest movie lengths in one query.
5. Find the total domestic sales across all box office rows.
6. Count how many movies were released after 2000.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-10-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
