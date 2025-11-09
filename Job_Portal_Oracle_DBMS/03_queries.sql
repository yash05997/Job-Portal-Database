-- 03_queries.sql
-- Common, exam-friendly SELECT queries (no PL/SQL required)

-- 1) Job search by keyword in title/description (case-insensitive)
-- :kw is your keyword (replace 'support' to test)
SELECT j.id, j.title, c.name company, j.location, j.employment_type, j.status
FROM job_listings j
JOIN companies c ON c.id = j.company_id
WHERE UPPER(j.title) LIKE '%'||UPPER('support')||'%'
   OR UPPER(j.description) LIKE '%'||UPPER('support')||'%';

-- 2) Job search filtered by location and minimum required experience
SELECT j.id, j.title, j.location, j.required_exp
FROM job_listings j
WHERE (UPPER(j.location) = UPPER('Mumbai'))
  AND (j.required_exp >= 1);

-- 3) Candidate search by name/headline/summary
SELECT cand.id, cand.full_name, cand.email, cand.location, cand.years_exp
FROM candidates cand
WHERE UPPER(cand.full_name) LIKE '%'||UPPER('data')||'%'
   OR UPPER(cand.headline) LIKE '%'||UPPER('data')||'%'
   OR UPPER(cand.summary) LIKE '%'||UPPER('data')||'%';

-- 4) Jobs that require a given skill (e.g., 'PL/SQL')
SELECT j.id, j.title
FROM job_listings j
WHERE EXISTS (
  SELECT 1
  FROM job_skills js
  JOIN skills s ON s.id = js.skill_id
  WHERE js.job_id = j.id AND UPPER(s.name) = UPPER('PL/SQL')
);

-- 5) Dashboard: job listing summary
SELECT * FROM v_job_listing_summary ORDER BY id;

-- 6) Candidate profiles with skills aggregated
SELECT * FROM v_candidate_profile ORDER BY id;

-- 7) Applications per candidate
SELECT c.full_name, COUNT(*) total_apps
FROM applications a
JOIN candidates c ON c.id = a.candidate_id
GROUP BY c.full_name
ORDER BY total_apps DESC;

-- 8) Upcoming interviews in next 7 days
SELECT i.id, c.full_name, j.title, i.start_time, i.end_time, i.mode
FROM interviews i
JOIN applications a ON a.id = i.application_id
JOIN candidates c ON c.id = a.candidate_id
JOIN job_listings j ON j.id = a.job_id
WHERE i.start_time BETWEEN SYSTIMESTAMP AND SYSTIMESTAMP + 7;
