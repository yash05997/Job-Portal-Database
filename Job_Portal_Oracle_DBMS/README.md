# 💼 Job Portal Database System

**Author:** Yash Saini  
**Project Type:** DBMS / Oracle SQL  
**Date Generated:** 2025-11-09  

---

## 📖 Project Description
The **Job Portal Database System** manages **job listings, candidate profiles, applications, and interview scheduling** for companies and recruiters.  
It centralizes the hiring process by allowing recruiters to post jobs, candidates to apply, and HR teams to track applications and interviews.

The project is designed for **Oracle Database (12c or later)** and includes **tables, sample data, views, and queries** for academic and practical demonstration.

---

## 🎯 System Features
- Company and recruiter management (each recruiter belongs to a company).  
- Candidate profiles with skills, location, and experience tracking.  
- Job listings with employment type, salary range, and required experience.  
- Application tracking with job–candidate linkage.  
- Interview scheduling with mode, timing, and status.  
- SQL-based search queries for jobs and candidates.  
- Views for recruiter dashboards and candidate summaries.  

---

## 📁 Database Tables
| Table Name | Description |
|-------------|-------------|
| **COMPANIES** | Stores company details and office locations. |
| **RECRUITERS** | Maintains recruiter information linked to companies. |
| **CANDIDATES** | Stores personal details and professional summaries. |
| **SKILLS** | Master list of available skills. |
| **CANDIDATE_SKILLS** | Maps candidates to their skills and proficiency levels. |
| **JOB_LISTINGS** | Contains job details, requirements, and status. |
| **JOB_SKILLS** | Maps jobs to required skills. |
| **APPLICATIONS** | Stores applications with candidate–job links and status. |
| **INTERVIEWS** | Tracks interviews scheduled for applications. |

---

## ⚙️ How to Run
1. Install **Oracle Database** or use [Oracle Live SQL](https://livesql.oracle.com/).  
2. Execute the scripts in order:
   ```sql
   @00_drop.sql
   @01_tables.sql
   @02_insert_data.sql
   @03_queries.sql
   ```
3. Verify created tables:
   ```sql
   SELECT table_name FROM user_tables ORDER BY table_name;
   ```
4. Explore sample queries and views:
   ```sql
   SELECT * FROM v_job_listing_summary;
   SELECT * FROM v_candidate_profile;
   ```

---

## 🧾 Files in this Package
| File | Description |
|------|--------------|
| `README.md` | Project documentation (this file) |
| `00_drop.sql` | Safely drops all objects before rebuild |
| `01_tables.sql` | Table creation script with constraints and indexes |
| `02_insert_data.sql` | Sample data for demo |
| `03_queries.sql` | Useful SQL queries and reports |
| `run_all.sql` | Executes all SQL scripts in order |
| `ERD.mmd` | ER diagram (Mermaid syntax viewable on GitHub) |

---

## 🧩 ER Diagram
The ERD shows entity relationships among companies, recruiters, candidates, skills, jobs, applications, and interviews.  
Open `ERD.mmd` in a Mermaid-compatible viewer (e.g., GitHub or VSCode).

---

## 📊 Sample Queries
- **Search jobs** by title, description, or location.  
- **Search candidates** by name or skills.  
- **View jobs requiring PL/SQL skills.**  
- **List total applications per candidate.**  
- **Get upcoming interviews in the next 7 days.**  

---

## 🧠 Learning Outcomes
- Demonstrates **RDBMS design and normalization** principles.  
- Implements **relational integrity** via primary/foreign keys.  
- Teaches **SQL joins, subqueries, and aggregate functions**.  
- Provides a real-world use case of database-backed hiring systems.

---

© 2025 | DBMS Project | Job Portal Database System
