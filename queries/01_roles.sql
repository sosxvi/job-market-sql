-- How many postings are there per role, and how many are internships?
SELECT role,
       COUNT(*) AS jobs,
       SUM(job_type = 'internship') AS internships
FROM target_jobs
GROUP BY role
ORDER BY jobs DESC;
