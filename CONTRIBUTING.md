# Contributing / adding a lesson

SQL-journey grows one lesson at a time: a lesson folder in this repo plus
matching questions in the SQL Bolt Arena (`index.html`). This guide is the
whole recipe — following it alone should be enough to publish a lesson.

## Rules that never change

- **Original wording.** Explanations and tasks are written in our own words.
  Link SQLBolt (or the source) as the lesson source; never copy its text.
- **End-with-SELECT.** Every answer — in `answers.sql` and in the Arena —
  ends with a `SELECT` that returns at least one row, so the result can be
  checked. Mutation answers (INSERT/UPDATE/DELETE/DDL) do the change first,
  then `SELECT` last to prove it landed.
- **Arena storage key.** Progress lives in `localStorage` under
  `sql-bolt-arena-v1`. Never rename it — that would wipe everyone's progress.
- **Classic dark UI.** The Arena keeps its dark slate, SQLBolt/DataLemur-style
  layout. No theme rewrites bundled into a lesson change.

## Lesson folder template

Copy [`templates/lesson/`](templates/lesson/) to `lesson-XX-<slug>/`
(two-digit number, kebab-case topic, e.g. `lesson-19-subqueries/`) and fill in:

- `README.md` — concepts explained in original wording, example queries, and
  the numbered task list (see the template skeleton).
- `answers.sql` — header comment, then one block per task:
  `-- Task N: <task in one line>`, `-- answer:` (or
  `-- my answer (checked):` for the repo owner's own checked answers), then
  the answer SQL ending in a non-empty `SELECT`.
- `lesson-XX-explanation.pdf` — the README explanation as a clean PDF for
  offline reading, named exactly like that.

Tables used throughout: `Movies(Id, Title, Director, Year, Length_minutes)`
and `BoxOffice(Movie_id, Rating, Domestic_sales, International_sales)`.
The Arena sample database adds three labelled sample rows (a long 8.7-rated
film, a movie with no director/box-office row, an unrated movie) plus one
orphan box-office row, so NULL/OUTER JOIN answers return visible rows.

## Arena question format

Questions live in the `DATA` object inside `index.html`
(`DATA.lessons[]` and `DATA.questions[]`). One question:

```json
{
  "id": "L19-01",
  "lesson": 19,
  "lessonTitle": "Subqueries",
  "n": 1,
  "difficulty": "Easy",
  "title": "Short question title",
  "prompt": "The task, in original wording. Then select ... to prove it.",
  "answer": "SELECT ...;",
  "hint": "One nudge, not the answer.",
  "mine": false
}
```

- `id` is `L<lesson>-<two-digit n>` and must never change once published
  (saved progress is keyed by it).
- `answer` follows the end-with-SELECT rule and is checked cell-by-cell.
- Topic tags are derived per lesson from `TOPIC_TAGS` in `index.html` —
  add the new lesson's tags there (e.g. `"subqueries"`).
- A lesson entry in `DATA.lessons[]` carries `num`, `title`, `folder`,
  `intro`, and concept sections; mirror an existing lesson's shape.

## Daily publishing checklist

1. Finish the lesson; write answers yourself, get them checked for logic.
2. Create `lesson-XX-<slug>/` from the template: README + answers.sql + PDF.
3. Add the Arena lesson + questions to `DATA` in `index.html`, plus its
   `TOPIC_TAGS` entry. Update every count (lessons/questions) in
   `index.html`, `404.html` and the root `README.md` progress table.
4. Validate: `python3 scripts/validate_lessons.py` — runs all 100+ answers
   against the Arena sample DB and checks counts agree everywhere.
5. Open a PR (or push, for the owner's lesson syncs). CI should run the
   same validation — see "Enabling CI" below (one-time setup).
6. After merge/push, both deployments update automatically (Vercel +
   GitHub Pages). Smoke-test them:
   `python3 scripts/smoke_test.py --commit <merge-sha>`
   — homepage, markers and custom 404 on both URLs. Then eyeball one
   question end-to-end (run + check + search/filter) on the live site.

## Sync flow in one line

Repo folder + Arena questions + counts → validate → PR/push to `main` →
Vercel and GitHub Pages redeploy → smoke test.

## Enabling CI (one-time, repo owner)

The validation script is ready; the GitHub Actions workflow that runs it on
pushes/PRs touching lesson folders or `index.html` must be added once via
the GitHub web UI (the automation token cannot write workflow files —
403). Create `.github/workflows/validate.yml` with:

```yaml
name: Validate lesson queries

on:
  push:
    paths:
      - "lesson-*/**"
      - "index.html"
      - "README.md"
      - "scripts/**"
      - ".github/workflows/validate.yml"
  pull_request:
    paths:
      - "lesson-*/**"
      - "index.html"
      - "README.md"
      - "scripts/**"
      - ".github/workflows/validate.yml"

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - name: Run every lesson answer against the Arena sample database
        run: python3 scripts/validate_lessons.py
```
