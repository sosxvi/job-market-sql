#!/usr/bin/env python3
"""Run a .sql file against jobs.db and print the result.   python3 run.py queries/01_roles.sql"""
import sqlite3, sys
from pathlib import Path
db = sqlite3.connect(f"file:{Path(__file__).parent / 'jobs.db'}?mode=ro", uri=True)   # read only, so nothing can break
try:
    cur = db.execute(Path(sys.argv[1]).read_text())
except sqlite3.Error as e:
    sys.exit(f"SQL error: {e}")
if not cur.description:
    sys.exit("Nothing to run yet. Write your query in the file and save it.")
rows = [[c[0] for c in cur.description]] + [["" if v is None else str(v) for v in r] for r in cur]
wide = [max(len(r[i]) for r in rows) for i in range(len(rows[0]))]
for n, r in enumerate(rows):
    print("  ".join(v.ljust(w) for v, w in zip(r, wide)))
    if n == 0: print("  ".join("-" * w for w in wide))
print(f"\n{len(rows) - 1} rows")
