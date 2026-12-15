# SQL-journey

My SQL practice repo, built while working through [SQLBolt](https://sqlbolt.com) as part of a 30-day SQL + DBMS track (Dec 2026 - Jan 2027).

Each lesson folder holds three things: a `README.md` explaining the concepts, an `answers.sql` with practice tasks and their answer queries, and a PDF of the explanation for offline reading. The explanations and tasks are original study notes written in our own words - SQLBolt is linked as the lesson source, and no lesson text is copied.

Tables used throughout: Movies(Id, Title, Director, Year, Length_minutes) and BoxOffice(Movie_id, Rating, Domestic_sales, International_sales).

## ⚡ SQL Bolt Arena — interactive website

**Live site (Vercel): https://sqljourney.vercel.app**
**Live site (GitHub Pages): https://sujithchalla12.github.io/SQL-journey/**

SQL Bolt Arena turns this repo's practice questions into a playable website. You type real SQL and run it in the browser against a sample Movies/BoxOffice database (SQLite via [sql.js](https://sql.js.org), WebAssembly) — every run/check uses a fresh copy of the database, and answers are checked cell-by-cell against the expected result, with specific feedback when a query is wrong.

- **18 lessons, 102 questions** (Lessons 1-18 — the full SQLBolt course, complete ✅)
- **Practice mode** — lesson order, hints, concept notes, reveal answer
- **Quiz mode** — shuffled questions, no hints, scored, summary at the end
- **Flashcards mode** — flip the card, grade yourself Again / Got it
- XP, solved count, accuracy and day streak, drafts auto-saved, progress saved in your browser
- Search and lesson/status/topic-tag filters — the filtered view is encoded in the URL, so **Copy link to this view** shares it exactly (e.g. `?tag=joins`)
- Keyboard shortcuts (Ctrl/Cmd+Enter to run, Ctrl/Cmd+Shift+Enter to check)

The interface follows the classic tutorial style of sites like SQLBolt and DataLemur — dark classic theme, lesson-contents sidebar, plain editor and data tables. The whole site is a single self-contained file — [`index.html`](index.html) at the repo root (sql.js and fonts load from CDN, everything else is inline). It is deployed from this repo's `main` branch on both Vercel and GitHub Pages, so every push updates both live sites. SEO basics included: canonical/Open Graph/Twitter meta, JSON-LD structured data, semantic HTML landmarks, [`robots.txt`](robots.txt) and [`sitemap.xml`](sitemap.xml).

## Progress

| Lesson | Topic | Status |
| --- | --- | --- |
| 1 | [SELECT queries 101](lesson-01-select-101/) | ✅ done |
| 2 | [Queries with constraints (Part 1)](lesson-02-constraints-part-1/) | ✅ done |
| 3 | [Queries with constraints (Part 2)](lesson-03-constraints-part-2/) | ✅ done |
| 4 | [Filtering and sorting query results](lesson-04-filtering-and-sorting/) | ✅ done |
| 5 | [Simple SELECT queries (review)](lesson-05-select-review/) | ✅ done |
| 6 | [Multi-table queries with JOINs](lesson-06-joins/) | ✅ done |
| 7 | [OUTER JOINs](lesson-07-outer-joins/) | ✅ done |
| 8 | [A short note on NULLs](lesson-08-nulls/) | ✅ done |
| 9 | [Queries with expressions](lesson-09-expressions/) | ✅ done |
| 10 | [Queries with aggregates (Part 1)](lesson-10-aggregates-part-1/) | ✅ done |
| 11 | [Queries with aggregates (Part 2)](lesson-11-aggregates-part-2/) | ✅ done |
| 12 | [Order of execution of a query](lesson-12-order-of-execution/) | ✅ done |
| 13 | [Inserting rows](lesson-13-inserting-rows/) | ✅ done |
| 14 | [Updating rows](lesson-14-updating-rows/) | ✅ done |
| 15 | [Deleting rows](lesson-15-deleting-rows/) | ✅ done |
| 16 | [Creating tables](lesson-16-creating-tables/) | ✅ done |
| 17 | [Altering tables](lesson-17-altering-tables/) | ✅ done |
| 18 | [Dropping tables](lesson-18-dropping-tables/) | ✅ done |

🎉 **SQLBolt complete — all 18 lessons done (16 Dec 2026).** Next in the track: GFG practice and DBMS theory.

## Folder guide

- `lesson-01-select-101/` - Lesson 1: SELECT queries 101
- `lesson-02-constraints-part-1/` - Lesson 2: Queries with constraints (Part 1)
- `lesson-03-constraints-part-2/` - Lesson 3: Queries with constraints (Part 2)
- `lesson-04-filtering-and-sorting/` - Lesson 4: Filtering and sorting query results
- `lesson-05-select-review/` - Lesson 5: Simple SELECT queries (review)
- `lesson-06-joins/` - Lesson 6: Multi-table queries with JOINs
- `lesson-07-outer-joins/` - Lesson 7: OUTER JOINs
- `lesson-08-nulls/` - Lesson 8: A short note on NULLs
- `lesson-09-expressions/` - Lesson 9: Queries with expressions
- `lesson-10-aggregates-part-1/` - Lesson 10: Queries with aggregates (Part 1)
- `lesson-11-aggregates-part-2/` - Lesson 11: Queries with aggregates (Part 2)
- `lesson-12-order-of-execution/` - Lesson 12: Order of execution of a query
- `lesson-13-inserting-rows/` - Lesson 13: Inserting rows
- `lesson-14-updating-rows/` - Lesson 14: Updating rows
- `lesson-15-deleting-rows/` - Lesson 15: Deleting rows
- `lesson-16-creating-tables/` - Lesson 16: Creating tables
- `lesson-17-altering-tables/` - Lesson 17: Altering tables
- `lesson-18-dropping-tables/` - Lesson 18: Dropping tables

Inside every lesson folder:

- `README.md` - concepts explained, with example queries and the task list
- `answers.sql` - each task as a comment, followed by its answer query
- `lesson-XX-explanation.pdf` - the same explanation as a clean PDF

## Contributing & checks

Adding a lesson (folder template, Arena question format, daily publishing
checklist): see [CONTRIBUTING.md](CONTRIBUTING.md) and
[`templates/lesson/`](templates/lesson/).

- `python3 scripts/validate_lessons.py` — runs every lesson/Arena answer
  against the sample database; fails on any error, empty final SELECT, or
  count drift. CI runs it on pushes/PRs touching lessons or `index.html`.
- `python3 scripts/smoke_test.py --commit <sha>` — checks both live
  deployments (homepage + custom 404) after a push.
