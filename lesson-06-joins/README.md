# Lesson 6 - Multi-table queries with JOINs

Real databases split information across tables: Movies holds titles and directors, BoxOffice holds ratings and sales. A JOIN lines two tables up by a shared value so one query can answer questions that span both.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### Keys: how tables point at each other

Each movie row has an Id that uniquely identifies it - its primary key. In BoxOffice, Movie_id stores that same number to say 'these sales belong to that movie' - a foreign key. The join condition matches the two: Movies.Id = BoxOffice.Movie_id. A join does not merge the tables permanently; it builds a combined result for that one query.

```sql
SELECT Movies.Title, BoxOffice.Rating
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id;
```

### INNER JOIN keeps only matches

An INNER JOIN returns a row only when a match exists on both sides. A movie with no BoxOffice row disappears from the result, and so does a BoxOffice row pointing at a missing movie. Strict, but exactly right when you only care about complete records.

```sql
SELECT Movies.Title, BoxOffice.Domestic_sales
FROM Movies
INNER JOIN BoxOffice
  ON Movies.Id = BoxOffice.Movie_id
WHERE BoxOffice.Domestic_sales > 200000000;
```

### Qualifying column names

Once two tables are involved, write column names as Table.Column. It prevents ambiguity when both tables have a similarly named column, and it makes the query self-documenting - a reader can see where every value comes from.

## Tasks

1. Show each movie's title with its domestic sales.
2. Show the title and rating of movies rated above 8.
3. Show title and international sales, biggest international sales first.
4. Show title and domestic sales for movies that earned over 200 million domestically.
5. Show director, title and rating for movies rated 8.5 or higher, best rating first.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-06-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
