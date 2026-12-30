-- Of the data jobs, how many ask for SQL, Power BI, both, or neither?
WITH flags AS (
  SELECT j.id,
         MAX(CASE WHEN s.skill = 'SQL' THEN 1 ELSE 0 END) AS wants_sql,
         MAX(CASE WHEN s.skill = 'Power BI' THEN 1 ELSE 0 END) AS wants_bi
  FROM target_jobs j
  LEFT JOIN job_skills s ON s.job_id = j.id
  WHERE j.role = 'data'
  GROUP BY j.id
)
SELECT CASE WHEN wants_sql AND wants_bi THEN 'both'
            WHEN wants_sql THEN 'SQL only'
            WHEN wants_bi THEN 'Power BI only'
            ELSE 'neither' END AS asks_for,
       COUNT(*) AS jobs
FROM flags
GROUP BY asks_for
ORDER BY jobs DESC;
