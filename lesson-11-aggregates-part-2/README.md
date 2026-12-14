# Lesson 11 - Queries with aggregates (Part 2)

Part 1 collapsed a whole table into one summary row. This part splits the rows into groups first - one group per director, per year, per rating - and then runs the aggregate inside each group, so the result has one summary row per group instead of one row overall.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### GROUP BY: one summary row per group

GROUP BY takes a column and buckets the rows by that column's values: every row with the same director lands in the same bucket. An aggregate in the SELECT list then summarises each bucket separately. So "how many movies has each director made?" is a count per bucket, not one count for the table.

```sql
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
GROUP BY Director;
```

The grouping column itself can (and usually should) appear in the SELECT list, because it labels each summary row. Other plain columns do not belong there - within a bucket there are many titles and years, so the database has no single value to show for them.

Grouping works on any column, and more than one aggregate can summarise the same buckets side by side:

```sql
SELECT Year, COUNT(*) AS Movies_released,
       AVG(Length_minutes) AS Average_length
FROM Movies
GROUP BY Year;
```

### HAVING: filtering groups after summarising

WHERE filters individual rows before any grouping happens, so it cannot test an aggregate - at WHERE time, the groups do not exist yet. HAVING fills that gap: it runs after GROUP BY and keeps or drops whole groups based on their summary values. "Directors who have made more than one movie" is a condition on a count, so it belongs in HAVING:

```sql
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
GROUP BY Director
HAVING COUNT(*) > 1;
```

A useful way to remember the split: WHERE asks "should this row take part?", HAVING asks "should this group appear in the result?". Both can appear in the same query - WHERE first trims the rows, then GROUP BY buckets what is left, then HAVING trims the buckets.

### Putting it together with ORDER BY

Grouped results have no guaranteed order, so add ORDER BY when the order matters - sorting by the aggregate itself is common, for example busiest directors first. Aliases given in the SELECT list can be reused in ORDER BY:

```sql
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
WHERE Year > 2000
GROUP BY Director
HAVING COUNT(*) > 1
ORDER BY Movies_made DESC;
```

Read top to bottom, that query says: take movies after 2000, bucket them by director, keep only directors with more than one such movie, and list the busiest first.

### Common mistakes

- **Aggregate condition in WHERE** - `WHERE COUNT(*) > 1` fails, because WHERE runs before grouping. Move it to HAVING.
- **Plain column beside aggregates** - selecting Title alongside a GROUP BY Director summary asks for one title per bucket when the bucket holds many. Select the grouping column and aggregates only.
- **Forgetting GROUP BY** - `SELECT Director, COUNT(*) FROM Movies` without GROUP BY collapses everything into a single row; the director shown is arbitrary. If you want one row per director, the GROUP BY is what creates those rows.
- **HAVING without GROUP BY** - legal but rarely useful: the whole table is treated as one group, so HAVING just decides whether that single summary row appears.

## Tasks

1. For each director, count how many movies they have made.
2. For each year, count how many movies were released and find the average length of those movies.
3. Find the directors who have made more than one movie, showing each director and their movie count.
4. For each director, find the total length in minutes of all their movies, longest total first.
5. Considering only movies released after 2000, find the directors with more than one such movie, busiest first.
6. Group the box office rows by rating and show the average domestic sales for each rating, keeping only ratings whose average domestic sales are over 100000000.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-11-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
