-- Which states have the most postings? Uses the first location each posting lists.
SELECT state, COUNT(*) AS jobs
FROM target_jobs
WHERE state IS NOT NULL
GROUP BY state
ORDER BY jobs DESC, state
LIMIT 10;
