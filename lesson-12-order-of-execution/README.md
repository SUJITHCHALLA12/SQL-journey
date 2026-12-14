# Lesson 12 - Order of execution of a query

You write a query starting with SELECT, but the database does not run it in the order you wrote it. Each clause runs at its own step, and knowing that order explains half the errors beginners hit - why an alias works in one clause and fails in another, and why some conditions belong in WHERE while others belong in HAVING.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The order clauses actually run

Written order and execution order are different. The database works through a query roughly like this:

1. **FROM / JOIN** - gather the rows from the table(s), combining joined tables.
2. **WHERE** - throw away rows that do not match the condition.
3. **GROUP BY** - bucket the surviving rows into groups.
4. **HAVING** - throw away whole groups that do not match.
5. **SELECT** - work out the output columns, expressions and aliases.
6. **DISTINCT** - remove duplicate output rows.
7. **ORDER BY** - sort what is left.
8. **LIMIT / OFFSET** - keep only the requested slice.

So when you read a query, read it in execution order, not top to bottom: "from these rows, keep these, group them, keep these groups, show these columns, sort, take the first few."

```sql
SELECT Director, COUNT(*) AS Movies_made
FROM Movies
WHERE Year > 2000
GROUP BY Director
HAVING COUNT(*) > 1
ORDER BY Movies_made DESC
LIMIT 3;
```

Execution: take all movies, keep only those after 2000, bucket by director, keep directors with more than one such movie, compute the count and name it Movies_made, sort busiest first, keep the top 3.

### Why aliases fail in WHERE but work in ORDER BY

An alias is created in the SELECT step - step 5. WHERE runs at step 2, before the alias exists, so referring to it there is an error:

```sql
-- Fails: Total_sales does not exist yet when WHERE runs
SELECT Title, Domestic_sales + International_sales AS Total_sales
FROM Movies
JOIN BoxOffice ON Movies.Id = BoxOffice.Movie_id
WHERE Total_sales > 500000000;
```

The fix is to repeat the expression in WHERE, since WHERE can use the original columns. ORDER BY runs at step 7, after SELECT, so aliases are fair game there:

```sql
SELECT Title, Domestic_sales + International_sales AS Total_sales
FROM Movies
JOIN BoxOffice ON Movies.Id = BoxOffice.Movie_id
WHERE Domestic_sales + International_sales > 500000000
ORDER BY Total_sales DESC;
```

### Why aggregates cannot go in WHERE

COUNT, SUM, AVG and friends summarise groups, and groups are only formed at step 3 - after WHERE. So `WHERE COUNT(*) > 1` asks for a summary that does not exist yet. Conditions on aggregates belong in HAVING (step 4), which runs once the groups exist. Conditions on plain row values belong in WHERE (step 2), and putting them there is also faster: rows removed early never reach the grouping step.

### LIMIT comes last

LIMIT is the final step, so it slices the already-filtered, already-sorted result. "The 3 longest movies released after 2000" works because WHERE removes the older movies first, ORDER BY sorts the survivors, and only then does LIMIT take 3:

```sql
SELECT Title, Length_minutes
FROM Movies
WHERE Year > 2000
ORDER BY Length_minutes DESC
LIMIT 3;
```

Without ORDER BY, LIMIT just takes whichever rows happen to come first - the order is not guaranteed.

### Common mistakes

- **Alias in WHERE** - the alias is born in SELECT, which runs after WHERE. Repeat the expression in WHERE instead.
- **Aggregate in WHERE** - groups do not exist yet at WHERE time. Move the condition to HAVING.
- **Row condition in HAVING** - legal in some databases, but wasteful and confusing: filter plain row values in WHERE so they are removed before grouping.
- **LIMIT without ORDER BY** - you get an arbitrary slice, not the top rows. Sort first, then limit.
- **Reading top to bottom** - SELECT is written first but runs fifth. Trace FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT when predicting what a query returns.

## Tasks

1. Show each movie's title and its length in hours (Length_minutes divided by 60.0) aliased as Length_hours, longest first, using the alias in ORDER BY. Keep only the 5 longest.
2. Considering only movies released after 2000, find each director's average movie length. The year filter must remove rows before grouping.
3. Group the box office rows by rating, keep only ratings with more than one movie, and show each rating with its movie count aliased as Movies_rated, most common rating first.
4. Find the titles and lengths of the 3 longest movies released after 2000, longest first.
5. List each director once, in alphabetical order.
6. Considering only movies rated 8.0 or higher, find each director's total domestic sales aliased as Total_domestic, keep only directors whose total is over 200000000, richest first, top 3 only.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-12-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
