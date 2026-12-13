# Lesson 5 - Simple SELECT queries (review)

A consolidation lesson: everything so far - choosing columns, filtering rows, sorting, and slicing - combined into single queries that answer realistic questions.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The clause order so far

Clauses always appear in a fixed written order: SELECT, then FROM, then WHERE, then ORDER BY, then LIMIT and OFFSET. You may leave clauses out, but you may not shuffle them. A query is read by the database in its own internal order, yet the written order is the grammar you must follow.

```sql
SELECT Title, Year
FROM Movies
WHERE Year > 2005
ORDER BY Year DESC
LIMIT 5;
```

### Filtering before sorting

WHERE decides which rows exist in the result; ORDER BY only arranges the survivors. That is why 'the longest movie before 2000' is a WHERE plus an ORDER BY plus LIMIT 1: filter to pre-2000 rows, sort longest first, keep the top one.

```sql
SELECT Title, Length_minutes
FROM Movies
WHERE Year < 2000
ORDER BY Length_minutes DESC
LIMIT 1;
```

### Reading a query like a sentence

A good habit: read your query aloud as a sentence - 'show me the title and year, from Movies, where the year is after 2005, newest first, only five'. If the sentence matches the question you meant to ask, the query is probably right.

## Tasks

1. Find movies released after 2005 (title and year), newest first.
2. Find the single longest movie released before 2000 (title and length).
3. Find Brad Bird's movies (title and year), oldest first.
4. Find movies with 'Story' in the title (title and year), oldest first.
5. Find the 3 shortest movies released in 2010 or later (title, year and length).

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-05-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
