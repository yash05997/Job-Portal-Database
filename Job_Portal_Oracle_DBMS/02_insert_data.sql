-- 02_insert_data.sql
-- Sample data for quick demo

-- Companies
INSERT INTO companies (name, website, location) VALUES ('TechNova Pvt Ltd','https://technova.example','Bengaluru');
INSERT INTO companies (name, website, location) VALUES ('FinEdge Solutions','https://finedge.example','Mumbai');
INSERT INTO companies (name, website, location) VALUES ('SkyWare Systems','https://skyware.example','Hyderabad');

-- Recruiters
INSERT INTO recruiters (company_id, full_name, email, phone) VALUES (1,'Aisha Mehta','aisha@technova.example','+91-9000000001');
INSERT INTO recruiters (company_id, full_name, email, phone) VALUES (2,'Rohan Verma','rohan@finedge.example','+91-9000000002');
INSERT INTO recruiters (company_id, full_name, email, phone) VALUES (3,'Priya Nair','priya@skyware.example','+91-9000000003');

-- Candidates
INSERT INTO candidates (full_name, email, phone, location, headline, summary, years_exp)
VALUES ('Len Kumar','len.kumar@example.com','+91-8000000001','Chandigarh','CS undergrad | Cybersecurity','Interested in SOC roles and cloud support.', 1);

INSERT INTO candidates (full_name, email, phone, location, headline, summary, years_exp)
VALUES ('Aman Gupta','aman.g@example.com','+91-8000000002','Delhi','Python Dev','Backend developer with Flask and SQL.', 2);

INSERT INTO candidates (full_name, email, phone, location, headline, summary, years_exp)
VALUES ('Sara Ali','sara.ali@example.com','+91-8000000003','Pune','Data Analyst','Excel, SQL, basic ML; looking for internship.', 0);

-- Skills
INSERT INTO skills (name) VALUES ('SQL');
INSERT INTO skills (name) VALUES ('Oracle');
INSERT INTO skills (name) VALUES ('PL/SQL');
INSERT INTO skills (name) VALUES ('Python');
INSERT INTO skills (name) VALUES ('Linux');
INSERT INTO skills (name) VALUES ('Cybersecurity');
INSERT INTO skills (name) VALUES ('SOC');
INSERT INTO skills (name) VALUES ('Cloud Support');

-- Candidate skills
INSERT INTO candidate_skills VALUES (1, 6, 'INTERMEDIATE');
INSERT INTO candidate_skills VALUES (1, 7, 'BEGINNER');
INSERT INTO candidate_skills VALUES (1, 8, 'INTERMEDIATE');
INSERT INTO candidate_skills VALUES (2, 1, 'ADVANCED');
INSERT INTO candidate_skills VALUES (2, 4, 'ADVANCED');
INSERT INTO candidate_skills VALUES (3, 1, 'INTERMEDIATE');

-- Job listings
INSERT INTO job_listings (company_id, recruiter_id, title, location, employment_type, min_salary, max_salary, currency, description, required_exp, status)
VALUES (1, 1, 'Junior SOC Analyst', 'Bengaluru', 'FULL_TIME', 400000, 700000, 'INR', 'Monitor alerts, escalate incidents, basic SIEM.', 0, 'OPEN');

INSERT INTO job_listings (company_id, recruiter_id, title, location, employment_type, min_salary, max_salary, currency, description, required_exp, status)
VALUES (2, 2, 'Cloud Support Associate', 'Mumbai', 'FULL_TIME', 500000, 900000, 'INR', 'L1-L2 support, AWS/Azure basics, tickets & SLAs.', 1, 'OPEN');

INSERT INTO job_listings (company_id, recruiter_id, title, location, employment_type, min_salary, max_salary, currency, description, required_exp, status)
VALUES (3, 3, 'PL/SQL Developer Intern', 'Hyderabad', 'INTERN', NULL, NULL, 'INR', 'Work with Oracle PL/SQL, write procedures and reports.', 0, 'OPEN');

-- Job skills
INSERT INTO job_skills VALUES (1, 6); -- Cybersecurity
INSERT INTO job_skills VALUES (1, 7); -- SOC
INSERT INTO job_skills VALUES (2, 8); -- Cloud Support
INSERT INTO job_skills VALUES (2, 5); -- Linux
INSERT INTO job_skills VALUES (3, 2); -- Oracle
INSERT INTO job_skills VALUES (3, 3); -- PL/SQL

-- Applications
INSERT INTO applications (candidate_id, job_id, status, cover_letter) VALUES (1, 1, 'APPLIED', 'Excited for SOC role.');
INSERT INTO applications (candidate_id, job_id, status, cover_letter) VALUES (1, 2, 'UNDER_REVIEW', 'Have cloud basics.');
INSERT INTO applications (candidate_id, job_id, status, cover_letter) VALUES (2, 2, 'APPLIED', 'Strong Python background.');

-- Interviews
INSERT INTO interviews (application_id, interviewer, mode, start_time, end_time, location, status, notes)
VALUES (2, 'Rohan Verma', 'ONLINE', SYSTIMESTAMP + INTERVAL '1' DAY, SYSTIMESTAMP + INTERVAL '1 01:00' DAY TO HOUR, NULL, 'SCHEDULED', 'Zoom link to be shared.');
