# Lesson 2 - Queries with constraints (Part 1)

Reading a whole table is rarely what you want. The WHERE clause filters rows: only rows where the condition is true make it into the result. This lesson covers comparison operators and how to combine conditions.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### Filtering with WHERE

WHERE goes after FROM and holds a condition that is tested against every row. Rows that pass are returned; rows that fail are left out. The comparison operators are = (equal), != or <> (not equal), <, <=, > and >=. Numbers are written as-is, while text values must be wrapped in single quotes.

```sql
SELECT Title
FROM Movies
WHERE Year > 2000;
```

```sql
SELECT Title
FROM Movies
WHERE Director = 'John Lasseter';
```

### Ranges and lists

BETWEEN checks whether a value falls inside a range, and it includes both end values. IN checks whether a value matches any item in a list. Both have negated forms, NOT BETWEEN and NOT IN, which keep the rows outside the range or list.

```sql
SELECT Title
FROM Movies
WHERE Year BETWEEN 2000 AND 2010;
```

```sql
SELECT Title
FROM Movies
WHERE Year IN (1995, 1999, 2003);
```

### Combining conditions with AND and OR

AND requires every condition to be true; OR requires at least one. When both appear together, AND binds more tightly than OR, so use parentheses whenever the grouping matters - they make your intent obvious to the next reader.

```sql
SELECT Title
FROM Movies
WHERE Length_minutes > 120 AND Year <= 2010;
```

## Tasks

1. Find the titles of movies released in 2000 or later.
2. Find the titles of movies directed by John Lasseter.
3. Find the titles of movies longer than 120 minutes and released in 2010 or earlier.
4. Find the titles of movies NOT directed by Andrew Stanton.
5. Find the titles of movies released between 2000 and 2010, including both years.
6. Find the titles of movies released in 1995, 1999 or 2003.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-02-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
