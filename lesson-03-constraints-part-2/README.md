# Lesson 3 - Queries with constraints (Part 2)

Exact matches are not always enough - sometimes you only know part of a text value. The LIKE operator matches text against a pattern, using two wildcard characters to stand in for the unknown parts.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The two wildcards

In a LIKE pattern, % matches any sequence of characters, including none at all - zero or more. The underscore _ matches exactly one character, no more and no less. Where you place the wildcards decides what kind of match you get: % at the end means 'starts with', % at the start means 'ends with', and % on both sides means 'contains'.

```sql
SELECT Title FROM Movies
WHERE Title LIKE 'T%';
```

```sql
SELECT Title FROM Movies
WHERE Title LIKE '%Story%';
```

### Matching a fixed shape

Because _ stands for exactly one character, a pattern like '____' matches four-character values, and 'Toy Stor_' matches both 'Toy Story' and any one-letter variant of that last character. Mixing both wildcards lets you describe quite precise shapes.

```sql
SELECT Title FROM Movies
WHERE Title LIKE 'Toy Stor_';
```

### Negating a pattern

NOT LIKE keeps the rows that do not match the pattern - useful for excluding a family of titles or names. One caution: in most databases LIKE is case-insensitive for plain ASCII text, but exact behaviour depends on the database and its settings, so write patterns in the case you actually mean.

```sql
SELECT Title FROM Movies
WHERE Title NOT LIKE '%Toy%';
```

## Tasks

1. Find the titles of movies whose title contains 'Toy Story'.
2. Find the titles of movies released between 2000 and 2005, including both years.
3. Find the titles of movies released in 2010, 2007 or 2011.
4. Find the titles of movies whose title starts with the letter T.
5. Find the titles of movies whose title ends with the letter s.
6. Find the titles of movies whose director's name contains 'son'.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-03-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
