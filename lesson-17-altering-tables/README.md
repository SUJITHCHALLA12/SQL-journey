# Lesson 17 - Altering tables

Tables are not frozen once created. As a project grows you need to add a column for new information, rename something that no longer fits, or remove a column you no longer use. `ALTER TABLE` changes the structure of an existing table without throwing away the rows already inside it.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### Adding a column

`ALTER TABLE ... ADD COLUMN` attaches a new column to an existing table. Every row that already exists gets NULL in the new column, unless you give the column a `DEFAULT`:

```sql
ALTER TABLE Movies ADD COLUMN Genre TEXT;
-- Existing rows now have Genre = NULL until you UPDATE them.

ALTER TABLE Movies ADD COLUMN Language TEXT DEFAULT 'English';
-- Existing rows immediately read 'English' in the new column.
```

The new column definition looks just like one in CREATE TABLE: a name, a type, and optional constraints. One limit in SQLite: a column added this way cannot be a PRIMARY KEY or UNIQUE, because the existing rows would all share the same starting value.

### Renaming a table or a column

Names can be changed in place - the data moves with the name:

```sql
ALTER TABLE Watchlist RENAME TO MyWatchlist;

ALTER TABLE Movies RENAME COLUMN Length_minutes TO Runtime_minutes;
```

After a rename, queries must use the new name; the old name no longer exists. Renaming is safe for the data, but anything outside the database that refers to the old name (app code, saved queries, reports) breaks until it is updated too.

### Dropping a column

When a column is no longer needed, it can be removed along with all its values:

```sql
ALTER TABLE Reviews DROP COLUMN Temp_note;
```

This is destructive: the values in that column are gone for good. A column that is a primary key, or that other constraints depend on, cannot be dropped. (Older SQLite versions did not support DROP COLUMN at all - people rebuilt the whole table instead. Modern SQLite, and most other databases, support it directly.)

### What ALTER TABLE cannot do

SQLite keeps ALTER TABLE deliberately small: add a column, rename a table or column, drop a column. Changing a column's type or adding a constraint to an existing column is not supported directly - the standard workaround is to create a new table with the shape you want, copy the rows across with INSERT INTO ... SELECT, drop the old table, and rename the new one. Bigger databases like PostgreSQL and MySQL support more ALTER operations natively, but the idea is identical.

### Common mistakes

- **Expecting values to appear** - a newly added column is NULL for every existing row unless it has a DEFAULT. Follow up with UPDATE if the rows need real values.
- **Using the old name after a rename** - after RENAME, only the new table or column name works.
- **Trying to add a PRIMARY KEY or UNIQUE column** - existing rows would collide, so SQLite rejects it. Add a plain column, fill it, and rebuild the table if you truly need the constraint.
- **Dropping a column you still need** - DROP COLUMN deletes the values permanently. Double-check the column name first.
- **Forgetting that structure changes affect everyone** - other queries and code using the table must match the new shape.

## Tasks

For every task, make the structure change, then SELECT last to prove the new shape - the SELECT is the last statement and must return at least one row.

1. Add a column Genre (TEXT) to Movies. Set the Genre of the movie with Id 1 to 'Animation'. Then select Title and Genre for the movie with Id 1.
2. Add a column Language (TEXT) to Movies with DEFAULT 'English'. Then select Title and Language for the movies with Id 1 and Id 5, in Id order.
3. Rename the Movies column Length_minutes to Runtime_minutes. Then select Title and Runtime_minutes for the movie with Id 10.
4. Create a table Studios with columns Id (INTEGER, primary key) and Name (TEXT). Insert one row: (1, 'Pixar'). Add a column Founded (INTEGER) to Studios, set Founded to 1986 for Id 1, then select all columns from Studios.
5. Create a table Reviews with columns Id (INTEGER, primary key), Movie_id (INTEGER), Comment (TEXT) and Temp_note (TEXT). Insert one row: (1, 9, 'A classic', 'draft'). Drop the Temp_note column, then select all columns from Reviews.
6. Create a table Watchlist with columns Movie_id (INTEGER, primary key) and Note (TEXT). Insert one row: (10, 'rewatch'). Rename the table to MyWatchlist, then select all columns from MyWatchlist.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-17-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
