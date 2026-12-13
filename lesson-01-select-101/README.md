# Lesson 1 - SELECT queries 101

The first skill in SQL is simply asking a table for data. A SELECT query names the columns you want and the table they live in, and the database hands back a result set - a temporary table made of exactly what you asked for.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The shape of a SELECT query

Every basic query has two parts: SELECT lists the columns to show, and FROM names the table to read them from. Column names are separated by commas, and the statement ends with a semicolon. SQL keywords are not case-sensitive, so SELECT and select mean the same thing, but writing keywords in capitals makes queries easier to read.

```sql
SELECT Title, Year
FROM Movies;
```

### Asking for every column

When you want all columns, the asterisk is shorthand for 'everything'. It is handy for a quick look at a table, but naming columns explicitly is better practice in real code, because the result stays predictable even if the table later gains new columns.

```sql
SELECT *
FROM Movies;
```

### Column order is your choice

The columns come back in the order you list them, not the order they are stored in. You can also repeat the same table in many queries - reading data never changes it.

```sql
SELECT Director, Title
FROM Movies;
```

## Tasks

1. Show every column of every movie.
2. Show only the title and year of every movie.
3. Show only the title and director of every movie.
4. Show the director and year of every movie, director first.
5. Show the title, year and length of every movie.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-01-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
