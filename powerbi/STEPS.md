# Open the dashboard (Power BI Desktop, on Windows)

1. Install Power BI Desktop, free, from the Microsoft Store.
2. On the GitHub page press Code > Download ZIP. Right-click the zip > Extract All.
3. In the `powerbi` folder, double-click `JobMarket.pbip`.
4. Press Refresh on the Home tab. If it asks how to connect to the web, pick Anonymous, then Connect. The data loads from this GitHub page.
5. Check it: 263 postings, 196 companies, 83% internships, 38% want both. Excel says 154, CA says 35.
6. Click Data in the role buttons. It should change to 166 postings, 51% want both, and SQL 111.
7. File > Save as > `dashboard.pbix`, and take a screenshot.

`design-preview.png` shows how it should look. It is a drawing made from the same data, not a Power BI screenshot.

## If the file will not open: build it by hand

1. Get data > Text/CSV > `jobs.csv` > Load. Do the same for `job_skills.csv`.
2. Model view: drag `id` in jobs onto `job_id` in job_skills if no line is there. Double-click the line and set Cross-filter direction to Both.
3. Report view: View > Themes > Browse for themes > `JobMarket.Report/StaticResources/RegisteredResources/theme.json` for the purple look.
4. Add a card (`id`, Count Distinct), a bar chart (`skill` by `job_id`, Count Distinct), a bar chart (`state` by `id`, Count Distinct), and a slicer (`role_name`).
