# Lesson 16 - Creating tables

So far every query has worked on tables that already existed. `CREATE TABLE` is how a new table is born: you name the table, list its columns with their data types, and optionally add constraints - rules the database enforces on every row that goes in.

> Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## Concepts

### The basic shape

```sql
CREATE TABLE Directors (
  Id INTEGER PRIMARY KEY,
  Name TEXT,
  Country TEXT
);
```

`CREATE TABLE` is followed by the table name and a parenthesised, comma-separated list of column definitions. Each definition is a column name, a data type, and any constraints for that column. The statement creates an empty table - rows still have to be added with INSERT.

### Column types

The type says what kind of value a column holds. The common ones in SQLite:

- `INTEGER` - whole numbers, like a year or a length in minutes.
- `REAL` - decimal numbers, like a rating of 8.3.
- `TEXT` - strings, like a title or a name.
- `BLOB` - raw binary data (rarely needed in practice exercises).

Other databases have more types (`VARCHAR(100)`, `BOOLEAN`, `DATE`, `DECIMAL`, and so on), but the idea is the same: pick the type that matches the data. SQLite is unusually flexible about types, while stricter databases reject a value that does not fit the column type.

### PRIMARY KEY

A primary key uniquely identifies each row - no two rows can share the same primary key value, and it can never be NULL:

```sql
Id INTEGER PRIMARY KEY
```

In SQLite, an `INTEGER PRIMARY KEY` column also auto-assigns increasing ids when you insert a row without one. A table can even have a **composite** primary key made of several columns together, declared after the column list:

```sql
CREATE TABLE MovieTags (
  Movie_id INTEGER,
  Tag TEXT,
  PRIMARY KEY (Movie_id, Tag)
);
```

Here the pair (Movie_id, Tag) must be unique, even though each column alone can repeat.

### NOT NULL, UNIQUE and DEFAULT

Constraints are rules attached to a column:

```sql
CREATE TABLE Genres (
  Id INTEGER PRIMARY KEY,
  Name TEXT NOT NULL UNIQUE
);
```

- `NOT NULL` - the column must always have a value; inserting a row without one is rejected.
- `UNIQUE` - no two rows may hold the same value in this column (a primary key is unique by definition, but other columns can be too).
- `DEFAULT value` - when an INSERT leaves the column out, this value is filled in automatically:

```sql
CREATE TABLE Watchlist (
  Movie_id INTEGER PRIMARY KEY,
  Priority INTEGER DEFAULT 3,
  Note TEXT
);
-- INSERT INTO Watchlist (Movie_id, Note) VALUES (10, 'rewatch');
-- Priority becomes 3 automatically.
```

### IF NOT EXISTS

Creating a table that already exists is an error. Adding `IF NOT EXISTS` makes the statement a safe no-op when the table is already there:

```sql
CREATE TABLE IF NOT EXISTS Reviews (
  Id INTEGER PRIMARY KEY,
  Movie_id INTEGER NOT NULL,
  Rating REAL,
  Comment TEXT
);
```

This is handy in setup scripts that may run more than once.

### Common mistakes

- **Forgetting the commas** between column definitions, or leaving a trailing comma after the last one - both are syntax errors.
- **Reusing an existing table name** - CREATE TABLE fails if the name is taken; use `IF NOT EXISTS` if that is acceptable, or DROP the old table first if you really mean to replace it.
- **No primary key** - a table without one allows duplicate rows and gives you no reliable way to point at a single row. Almost every table should have one.
- **Wrong type for the data** - storing a rating like 8.3 in an INTEGER column, or a year as TEXT, makes comparisons and sorting behave strangely.
- **Expecting rows to appear** - CREATE TABLE only makes the empty structure. Insert rows, then SELECT to see them.

## Tasks

For every task, create the table, insert the row(s) given, and then SELECT from the new table last to prove it exists and holds the data - the SELECT is the last statement and must return at least one row.

1. Create a table Directors with columns Id (INTEGER, primary key), Name (TEXT) and Country (TEXT). Insert one row: (1, 'John Lasseter', 'USA'). Then select all columns from Directors.
2. Create a table Genres with columns Id (INTEGER, primary key) and Name (TEXT, NOT NULL and UNIQUE). Insert one row: (1, 'Animation'). Then select all columns from Genres.
3. Create a table Watchlist with columns Movie_id (INTEGER, primary key), Priority (INTEGER with DEFAULT 3) and Note (TEXT). Insert Movie_id 10 with Note 'rewatch', leaving Priority out so the default fills it in. Then select all columns from Watchlist.
4. Using IF NOT EXISTS, create a table Reviews with columns Id (INTEGER, primary key), Movie_id (INTEGER, NOT NULL), Rating (REAL) and Comment (TEXT). Insert one row: (1, 9, 9.5, 'A classic'). Then select all columns from Reviews.
5. Create a table Studios with columns Id (INTEGER, primary key), Name (TEXT, NOT NULL), Founded (INTEGER) and Headquarters (TEXT). Insert two rows: (1, 'Pixar', 1986, 'Emeryville') and (2, 'Studio Ghibli', 1985, 'Tokyo'). Then select all columns from Studios in Id order.
6. Create a table MovieTags with columns Movie_id (INTEGER) and Tag (TEXT), with a composite primary key on (Movie_id, Tag). Insert two rows: (1, 'family') and (1, 'classic'). Then select all columns from MovieTags ordered by Movie_id, then Tag.

## Files in this folder

- `answers.sql` - the tasks above with their answer queries.
- `lesson-16-explanation.pdf` - a PDF version of this explanation, for reading offline.

Lesson source: [SQLBolt](https://sqlbolt.com). The explanations and tasks here are original study notes written in our own words.
