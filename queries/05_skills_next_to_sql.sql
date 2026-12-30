-- When a posting asks for SQL, what else does it ask for?
SELECT b.skill,
       COUNT(*) AS jobs,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM job_skills s JOIN target_jobs t ON t.id = s.job_id WHERE s.skill = 'SQL')) AS percent_of_sql_jobs
FROM job_skills a
JOIN job_skills b ON b.job_id = a.job_id AND b.skill <> 'SQL'
JOIN target_jobs j ON j.id = a.job_id
WHERE a.skill = 'SQL'
GROUP BY b.skill
ORDER BY jobs DESC
LIMIT 8;
