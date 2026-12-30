# What do entry-level tech employers ask for?

I'm looking for an internship in IT or data, so I looked at what the postings actually want.
This project uses SQL to answer that from 263 US postings at 196 companies, collected in December 2026.

## What the data says
- **Excel, SQL and Power BI lead.** Excel is in 59% of postings, SQL in 51% and Power BI in 50%.
- **For data jobs, SQL and Power BI come as a pair.** 84 of 166 data postings ask for both. Only 29 ask for neither.
- **Networking and infrastructure jobs want different things.** Troubleshooting is in 80%, Python in 60%, and Linux and networking in 57% each.
- **IT support jobs are mostly about troubleshooting** (82%), then networking (53%).
- **California, Texas and New York have the most postings,** with Ohio close behind.

## The queries
| File | Question | SQL used |
|---|---|---|
| `01_roles.sql` | How many postings per role? | GROUP BY, conditional SUM |
| `02_top_skills.sql` | Which skills come up most? | JOIN, subquery |
| `03_top_skills_by_role.sql` | Top five skills in each role? | CTE, window function |
| `04_states.sql` | Where are the jobs? | WHERE, LIMIT |
| `05_skills_next_to_sql.sql` | What gets asked for alongside SQL? | self join |
| `06_data_tool_coverage.sql` | How many data jobs want SQL, Power BI, or both? | LEFT JOIN, CASE |

`setup.sql` cleans the skill names first. Postings say "excel", "microsoft excel" or "strong excel skills",
and a plain search for "excel" also matches "excellent communication".

## The dashboard
`powerbi/JobMarket.pbip` is a Power BI project with the same data, filterable by role. How to open it: `powerbi/STEPS.md`.

![Design preview](powerbi/design-preview.png)

*Design preview drawn from the same data, not a Power BI screenshot.*

## Run it
Needs only Python 3.

    python3 export.py                          # clean the data, write the Power BI files
    python3 run.py queries/02_top_skills.sql   # run any query

## Limits
- The postings come from a personal job search aimed at IT and data internships, so this is not the whole job market.
  Most are data internships, which pushes the overall Excel, SQL and Power BI numbers up. The per-role results are fairer.
- An AI model pulled the skills out of each posting's text, so some will be wrong or missed.
- Support (17) and infrastructure (30) are small groups.
- State is the first location a posting lists.

Built with help from Claude.
