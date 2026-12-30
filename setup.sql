-- Postings name the same skill many ways ("excel", "microsoft excel", "strong excel skills").
-- This table says which wording counts as which skill. unless = wording that looks like a match but is not.
DROP VIEW IF EXISTS job_skills;
DROP VIEW IF EXISTS target_jobs;
DROP TABLE IF EXISTS skill_names;
CREATE TABLE skill_names(name TEXT, pattern TEXT, unless TEXT);
INSERT INTO skill_names VALUES
  ('Excel', '%excel%', '%excellent%'),
  ('SQL', '%sql%', '%nosql%'),
  ('Power BI', '%power bi%', NULL),
  ('Tableau', '%tableau%', NULL),
  ('Python', '%python%', NULL),
  ('Linux', '%linux%', '%linux+%'),
  ('Microsoft Office', '%microsoft office%', NULL),
  ('Microsoft Office', '%ms office%', NULL),
  ('Microsoft Office', '%microsoft 365%', NULL),
  ('Troubleshooting', '%troubleshoot%', NULL),
  ('Communication', '%communication%', '%communications%'),
  ('Customer service', '%customer service%', NULL),
  ('Customer service', '%customer support%', NULL),
  ('Networking', '%tcp/ip%', NULL),
  ('Networking', '%networking%', '%certif%'),
  ('Git', 'git%', NULL),
  ('Git', '% git%', NULL),
  ('Git', '%(git%', NULL),
  ('Cisco or Juniper', '%cisco%', NULL),
  ('Cisco or Juniper', '%juniper%', NULL),
  ('CCNA or CompTIA cert', '%ccna%', NULL),
  ('CCNA or CompTIA cert', '%comptia%', NULL),
  ('Ticketing systems', '%ticketing%', NULL),
  ('Active Directory', '%active directory%', NULL),
  ('Cloud (AWS, Azure, GCP)', '%aws%', '%saws%'),
  ('Cloud (AWS, Azure, GCP)', '%azure%', '%azure devops%'),
  ('Cloud (AWS, Azure, GCP)', '%gcp%', NULL),
  ('Data visualization', '%visualiz%', NULL),
  ('Data visualization', '%dashboard%', NULL);

-- One row per job and skill, however many ways the posting says it.
CREATE VIEW job_skills AS
SELECT DISTINCT s.job_id, n.name AS skill
FROM skills s
JOIN skill_names n ON s.skill LIKE n.pattern AND (n.unless IS NULL OR s.skill NOT LIKE n.unless);

-- 'other' is everything outside IT, data and marketing.
CREATE VIEW target_jobs AS SELECT * FROM jobs WHERE role <> 'other';
