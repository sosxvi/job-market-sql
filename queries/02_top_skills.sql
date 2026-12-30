-- Which skills do the most postings ask for?
SELECT s.skill,
       COUNT(*) AS jobs,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM target_jobs)) AS percent
FROM job_skills s
JOIN target_jobs j ON j.id = s.job_id
GROUP BY s.skill
ORDER BY jobs DESC;
