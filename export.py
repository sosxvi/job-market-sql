#!/usr/bin/env python3
"""Apply setup.sql to jobs.db and write the two files Power BI reads."""
import csv, sqlite3
from pathlib import Path
here = Path(__file__).parent
db = sqlite3.connect(here / "jobs.db")
db.executescript((here / "setup.sql").read_text())
db.commit()
(here / "powerbi").mkdir(exist_ok=True)
for name, query in {"jobs": """SELECT *, CASE role WHEN 'support' THEN 'IT support' WHEN 'infra' THEN 'Networking' WHEN 'data' THEN 'Data'
                               WHEN 'it_business' THEN 'IT business' WHEN 'marketing' THEN 'Marketing' ELSE 'Mixed' END AS role_name
                               FROM target_jobs""",
                    "job_skills": "SELECT s.* FROM job_skills s JOIN target_jobs j ON j.id = s.job_id"}.items():
    rows = db.execute(query)
    with open(here / "powerbi" / f"{name}.csv", "w", newline="", encoding="utf-8-sig") as f:
        out = csv.writer(f)
        out.writerow([c[0] for c in rows.description])
        out.writerows(rows)
