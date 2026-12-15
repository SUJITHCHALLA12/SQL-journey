# Lesson 18 - Dropping tables

The final lesson is about removing tables altogether. `DROP TABLE` deletes a table's structure and every row in it, in one statement. It is the clean-up tool for tables that are no longer needed - and the most destructive statement in this course, so it deserves respect.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### Dropping a table

```sql
DROP TABLE Scratch;
```

After this runs, the table is gone: its columns, its rows, its indexes - everything. A SELECT from it now fails because there is nothing to select from. This is very different from DELETE, which removes rows but keeps the empty table ready for new data:

- `DELETE FROM Movies;` - all rows gone, table still exists.
- `DROP TABLE Movies;` - rows and table both gone.

### IF EXISTS

Dropping a table that does not exist is an error. `IF EXISTS` turns it into a safe no-op, which is handy in setup and clean-up scripts that may run more than once:

```sql
DROP TABLE IF EXISTS OldReviews;
```

This pairs with `CREATE TABLE IF NOT EXISTS` from Lesson 16: together they let a script rebuild a table from scratch reliably - drop the old version if present, then create the fresh one.

### Checking what tables exist

SQLite keeps a catalogue of its own tables in `sqlite_master`. Querying it is a neat way to prove a drop worked:

```sql
SELECT name FROM sqlite_master
WHERE type = 'table'
ORDER BY name;
```

A dropped table simply no longer appears in this list, while every other table is untouched - dropping one table never affects the data in another.

### Recreating after a drop

Once a table is dropped, its name is free again. You can immediately create a new table with the same name but a different shape:

```sql
DROP TABLE Archive;
CREATE TABLE Archive (Id INTEGER PRIMARY KEY, Title TEXT, Archived_on TEXT);
```

The new table starts empty - none of the old rows come back. This drop-and-recreate pattern is also the last step of the table-rebuild workaround from Lesson 17.

### Common mistakes

- **Confusing DROP with DELETE** - DELETE empties a table; DROP removes the table itself. If you only wanted the rows gone, DROP takes the structure too.
- **Dropping the wrong table** - there is no undo and no confirmation prompt. Read the table name twice before running it, especially on a real database.
- **Forgetting IF EXISTS in scripts** - a clean-up script that errors on the first run because the table was never created stops halfway. IF EXISTS keeps it safe to re-run.
- **Expecting the data back** - recreating a table with the same name gives you an empty table, not the old data. Backups are the only way back from a drop.
- **Dropping a table other things depend on** - views, triggers and foreign keys in other tables may reference it. On bigger databases this can block the drop or break those objects.

## Tasks

For every task, make the change, then SELECT last to prove the result - the SELECT is the last statement and must return at least one row. Listing the tables in sqlite_master is a good proof that a table is gone.

1. Create a table Scratch with columns Id (INTEGER, primary key) and Note (TEXT). Insert one row: (1, 'temporary'). Drop the Scratch table. Then list the names of all tables from sqlite_master where type is 'table', in name order.
2. Drop the table OldReviews if it exists (it does not - this should be a safe no-op). Then list the names of all tables from sqlite_master where type is 'table', in name order.
3. Create a table Archive with columns Id (INTEGER, primary key) and Title (TEXT). Insert one row: (1, 'Toy Story'). Drop Archive, then create it again with columns Id (INTEGER, primary key), Title (TEXT) and Archived_on (TEXT). Insert one row: (1, 'Toy Story', '2026-12-16'). Then select all columns from Archive.
4. Drop the Boxoffice table. Then select Title from Movies for the movie with Id 1, to prove Movies is untouched.
5. Create two tables: TempA with columns Id (INTEGER, primary key) and Note (TEXT), and TempB with the same columns. Insert one row into each: (1, 'a') and (1, 'b'). Drop both tables. Then list the names of all tables from sqlite_master where type is 'table', in name order.
6. Drop the Movies table if it exists, then drop it if it exists a second time (the second drop is a safe no-op). Then select Movie_id and Rating from Boxoffice for the row with Movie_id 1.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-18-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
