#!/usr/bin/env python3
"""Validate every lesson answer against the Arena sample database.

Runs, each in a fresh SQLite database seeded exactly like the Arena
(SAMPLE_SCHEMA extracted from index.html, so this never drifts from the site):

  1. every Arena question's answer (DATA.questions in index.html), and
  2. every task in each lesson-*/answers.sql (split on "-- Task N:" markers).

Fails (exit 1) if any answer errors, or its final statement is not a SELECT
returning at least one row (the end-with-SELECT rule for mutations).
Also checks content consistency: lesson folders have README.md + answers.sql
+ lesson-XX-explanation.pdf, Arena lesson/question counts match the folders
and per-lesson task counts, and the root README states those counts.

Usage:  python3 scripts/validate_lessons.py [--root DIR]
No third-party dependencies.
"""
import argparse
import json
import re
import sqlite3
import sys
from pathlib import Path


def extract_arena(html: str):
    m = re.search(r"var DATA = (\{.*?\});\s*var LESSONS", html, re.S)
    if not m:
        raise SystemExit("FAIL: could not find DATA in index.html")
    data = json.loads(m.group(1))
    start = html.find("var SAMPLE_SCHEMA = ")
    if start == -1:
        raise SystemExit("FAIL: could not find SAMPLE_SCHEMA in index.html")
    i = html.index("[", start)
    depth, in_str, j = 0, False, i
    while j < len(html):
        ch = html[j]
        if in_str:
            if ch == "\\":
                j += 1
            elif ch == '"':
                in_str = False
        elif ch == '"':
            in_str = True
        elif ch == "[":
            depth += 1
        elif ch == "]":
            depth -= 1
            if depth == 0:
                break
        j += 1
    seed = json.loads(html[i:j + 1])
    return data, seed


def split_statements(sql: str):
    """Split SQL on semicolons outside strings and -- comments."""
    out, buf, i, in_str = [], [], 0, False
    while i < len(sql):
        ch = sql[i]
        if in_str:
            buf.append(ch)
            if ch == "'":
                if i + 1 < len(sql) and sql[i + 1] == "'":
                    buf.append(sql[i + 1]); i += 1
                else:
                    in_str = False
        elif ch == "'":
            in_str = True; buf.append(ch)
        elif sql.startswith("--", i):
            j = sql.find("\n", i)
            i = len(sql) if j == -1 else j
            continue
        elif ch == ";":
            stmt = "".join(buf).strip()
            if stmt:
                out.append(stmt)
            buf = []
        else:
            buf.append(ch)
        i += 1
    stmt = "".join(buf).strip()
    if stmt:
        out.append(stmt)
    return out


def run_answer(seed, sql: str, label: str, failures: list) -> None:
    stmts = split_statements(sql)
    if not stmts:
        failures.append(f"{label}: no statements")
        return
    con = sqlite3.connect(":memory:")
    try:
        for s in seed:
            con.execute(s)
        rows = None
        for stmt in stmts:
            cur = con.execute(stmt)
            rows = cur.fetchall() if cur.description else None
        last = stmts[-1].lstrip().upper()
        if not (last.startswith("SELECT") or last.startswith("WITH")):
            failures.append(f"{label}: final statement is not a SELECT "
                            f"(end-with-SELECT rule): {stmts[-1][:80]!r}")
        elif not rows:
            failures.append(f"{label}: final SELECT returned zero rows")
    except sqlite3.Error as e:
        failures.append(f"{label}: SQL error: {e}")
    finally:
        con.close()


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=str(Path(__file__).resolve().parent.parent))
    root = Path(ap.parse_args().root)
    failures: list = []

    html = (root / "index.html").read_text(encoding="utf-8")
    data, seed = extract_arena(html)
    lessons, questions = data["lessons"], data["questions"]

    # 1. Arena answers
    for q in questions:
        run_answer(seed, q["answer"], f"Arena {q['id']} ({q['title']})", failures)

    # 2. Lesson folders + answers.sql tasks
    folders = sorted(p for p in root.glob("lesson-*") if p.is_dir())
    per_lesson_tasks = {}
    for folder in folders:
        num = int(folder.name.split("-")[1])
        for name in ("README.md", "answers.sql", f"lesson-{num:02d}-explanation.pdf"):
            if not (folder / name).is_file():
                failures.append(f"{folder.name}: missing {name}")
        text = (folder / "answers.sql").read_text(encoding="utf-8")
        parts = re.split(r"^-- Task (\d+):", text, flags=re.M)
        # parts: [header, num, body, num, body, ...]
        tasks = [(parts[i], parts[i + 1]) for i in range(1, len(parts), 2)]
        per_lesson_tasks[num] = len(tasks)
        for task_num, body in tasks:
            # body starts with the rest of the "-- Task N: ..." comment line
            body = body.split("\n", 1)[1] if "\n" in body else ""
            run_answer(seed, body, f"{folder.name} Task {task_num}", failures)

    # 3. Count consistency (folders vs Arena vs root README)
    if len(folders) != len(lessons):
        failures.append(f"lesson folders ({len(folders)}) != Arena lessons ({len(lessons)})")
    arena_per_lesson = {}
    for q in questions:
        arena_per_lesson[q["lesson"]] = arena_per_lesson.get(q["lesson"], 0) + 1
    for num, count in sorted(per_lesson_tasks.items()):
        if arena_per_lesson.get(num) != count:
            failures.append(f"lesson {num}: answers.sql tasks ({count}) != "
                            f"Arena questions ({arena_per_lesson.get(num)})")
    readme = (root / "README.md").read_text(encoding="utf-8")
    for needle in (f"{len(lessons)} lessons", f"{len(questions)} questions"):
        if needle not in readme:
            failures.append(f"root README does not state {needle!r}")

    total = len(questions) + sum(per_lesson_tasks.values())
    if failures:
        print(f"FAIL: {len(failures)} problem(s) across {total} answers:")
        for f in failures:
            print("  -", f)
        return 1
    print(f"OK: {total} answers validated "
          f"({len(questions)} Arena + {sum(per_lesson_tasks.values())} answers.sql tasks) "
          f"across {len(folders)} lessons; counts consistent.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
