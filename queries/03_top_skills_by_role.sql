-- What are the five most requested skills within each role?
WITH counts AS (
  SELECT j.role, s.skill, COUNT(*) AS jobs
  FROM target_jobs j
  JOIN job_skills s ON s.job_id = j.id
  GROUP BY j.role, s.skill
), ranked AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY role ORDER BY jobs DESC, skill) AS place
  FROM counts
)
SELECT r.role, r.place, r.skill, r.jobs,
       ROUND(100.0 * r.jobs / (SELECT COUNT(*) FROM target_jobs t WHERE t.role = r.role)) AS percent
FROM ranked r
WHERE r.place <= 5 AND r.role <> 'hybrid'   -- only 2 hybrid jobs, too few to rank
ORDER BY r.role, r.place;
