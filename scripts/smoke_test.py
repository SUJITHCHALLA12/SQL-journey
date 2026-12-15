#!/usr/bin/env python3
"""Deployment smoke test for SQL Bolt Arena (Vercel + GitHub Pages).

Checks both live deployments: homepage loads with the Arena title and
question count, the progress storage key is present, and a bad URL returns
the custom 404 page. Run after every push/merge that changes index.html.

Usage:  python3 scripts/smoke_test.py [--commit SHA]
Exit 0 = all checks pass on both deployments. No third-party dependencies.
Note: run/check/search interaction is client-side JS; this script verifies
the served page contains the hooks for it (search input, filters, editor).
"""
import argparse
import sys
import urllib.error
import urllib.request

BASES = ["https://sqljourney.vercel.app", "https://sujithchalla12.github.io/SQL-journey"]
HOME_MARKERS = ["SQL Bolt Arena", "102", "sql-bolt-arena-v1",
                'id="search"', 'id="lessonFilter"', 'id="tagFilter"', 'id="editor"']


def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": "sql-journey-smoke-test"})
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            return r.status, r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode("utf-8", "replace")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--commit", default="", help="commit SHA to record with the result")
    args = ap.parse_args()
    failures = []
    for base in BASES:
        status, body = fetch(base + "/")
        if status != 200:
            failures.append(f"{base}/ -> HTTP {status}")
        for marker in HOME_MARKERS:
            if marker not in body:
                failures.append(f"{base}/ missing marker {marker!r}")
        status, body = fetch(base + "/this-page-does-not-exist-smoke-test")
        if status != 404:
            failures.append(f"{base} bad URL -> HTTP {status}, expected 404")
        if "404" not in body:
            failures.append(f"{base} bad URL did not return the custom 404 page")
        print(f"{base}: homepage + custom 404 checked")
    if args.commit:
        print(f"commit: {args.commit}")
    if failures:
        print("FAIL:")
        for f in failures:
            print("  -", f)
        return 1
    print("OK: both deployments pass the smoke test.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
