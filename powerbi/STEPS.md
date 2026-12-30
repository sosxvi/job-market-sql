# Dashboard steps (Power BI Desktop, on Windows)

1. Install Power BI Desktop, free, from the Microsoft Store.
2. Get data > Text/CSV > `jobs.csv` > Load. Do the same for `job_skills.csv`.
3. Model view (left side): drag `id` in jobs onto `job_id` in job_skills if no line is there. Double-click the line and set Cross-filter direction to Both.
4. Report view, add these:
   - Card: `id` from jobs, set to Count (Distinct). Should say 263.
   - Bar chart: `skill` on the Y axis, `job_id` on the X axis set to Count (Distinct). Excel should say 154.
   - Bar chart: `state` on the Y axis, `id` on the X axis set to Count (Distinct). CA should say 35.
   - Slicer: `role`.
5. Test it: pick `data` in the slicer. The card should say 166 and SQL should say 111.
6. Save as `powerbi/dashboard.pbix` and take a screenshot for the README.
