# Lesson 13 - Inserting rows

So far every query only read data. INSERT is the first statement that changes a table: it adds brand-new rows. The shape is simple - name the table, name the columns, give the values - but the details (which columns you list, how many values you give, what happens to columns you skip) decide whether the row lands correctly or the statement errors out.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The basic shape

```sql
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
VALUES (101, 'Inside Out', 'Pete Docter', 2015, 95);
```

Three parts: the table (`Movies`), a column list in parentheses, and one `VALUES (...)` group holding exactly one value per listed column, in the same order. Text values go in single quotes; numbers do not.

### Column list vs positional values

The column list is optional. Without it, you must supply a value for **every** column, in the table's own column order:

```sql
INSERT INTO Movies
VALUES (102, 'Coco', 'Lee Unkrich', 2017, 105);
```

This works, but it is fragile: if the table's columns are ever reordered or a new column is added, positional inserts silently put values in the wrong places or fail. Naming the columns is the safer habit, and it also lets you list them in any order you like.

### Inserting several rows at once

One statement can add many rows - just separate the value groups with commas:

```sql
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
VALUES (103, 'Onward', 'Dan Scanlon', 2020, 102),
       (104, 'Luca', 'Enrico Casarosa', 2021, 95);
```

Every group must still match the column list in count and order.

### Omitting columns

Columns you leave out of the list get their default value, or NULL if the table defines no default:

```sql
INSERT INTO Movies (Id, Title, Director)
VALUES (105, 'Soul', 'Pete Docter');
-- Year and Length_minutes become NULL
```

That is legal, but remember what NULL means from Lesson 8: the value is unknown, so comparisons and aggregates will skip it until someone fills it in.

### Inserting from a SELECT

VALUES is not the only source. `INSERT INTO ... SELECT` copies rows produced by a query into the table - the SELECT just has to return the same number of columns, in matching order:

```sql
INSERT INTO Movies (Id, Title, Director, Year, Length_minutes)
SELECT Id + 200, Title || ' (re-release)', Director, 2026, Length_minutes
FROM Movies
WHERE Id = 1;
```

This is how you duplicate or transform existing data in bulk instead of typing rows by hand.

### Common mistakes

- **Unquoted text** - `VALUES (101, Inside Out, ...)` fails; strings need single quotes: `'Inside Out'`. An apostrophe inside a string is escaped by doubling it: `'A Bug''s Life'`.
- **Column count mismatch** - listing 5 columns but giving 4 values (or 6) is an error. Count both sides before running.
- **Values in the wrong order** - the database trusts position, not meaning. `VALUES (101, 2015, 'Inside Out', ...)` tries to store a year as the title. The column list is your contract; values must follow it.
- **Duplicate primary key** - Id is the primary key of Movies, so inserting a row with an Id that already exists is rejected. New rows need fresh Ids.
- **Forgetting the change is permanent** - unlike SELECT, INSERT modifies the table. Run a quick SELECT after inserting to confirm the new row looks the way you expected.

## Tasks

For every task, insert the row(s) and then SELECT the new row(s) to prove they landed - the SELECT is the last statement.

1. Insert a new movie with Id 101, title 'Inside Out', director 'Pete Docter', year 2015 and length 95 minutes, naming every column. Then select the new row.
2. Insert a new movie with Id 102, title 'Coco', director 'Lee Unkrich', year 2017 and length 105 minutes, without naming the columns (positional values). Then select the new row.
3. In a single INSERT statement, add two movies: Id 103, 'Onward', 'Dan Scanlon', 2020, 102 minutes; and Id 104, 'Luca', 'Enrico Casarosa', 2021, 95 minutes. Then select both new rows in Id order.
4. Insert a movie with only Id 105, title 'Soul' and director 'Pete Docter', leaving Year and Length_minutes out so they become NULL. Then select the new row.
5. Insert the movie Id 101, 'Inside Out', 'Pete Docter', 2015, 95 minutes, then insert its BoxOffice row: movie 101, rating 8.1, domestic sales 356461711, international sales 501547979. Then select the movie's title together with its rating.
6. Using INSERT INTO ... SELECT, add a re-release of the movie with Id 1: new Id 201 (Id + 200), title with ' (re-release)' appended, same director and length, year 2026. Then select the new row.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-13-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
