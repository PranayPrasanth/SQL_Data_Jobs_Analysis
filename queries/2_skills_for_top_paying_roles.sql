
--Question: What skills are required for the top-paying data analyst roles?

WITH top_paying_jobs AS (
SELECT
    job_id AS id,
    job_title AS title,
    name AS company,
    job_schedule_type AS type,
    salary_year_avg AS salary,
    job_posted_date:: DATE AS date
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10
)

SELECT id,
    job_title AS title,
    name AS company,
    job_schedule_type AS type,
    salary_year_avg AS salary,
    job_posted_date:: DATE AS date,
    skill_id
    FROM top_paying_jobs
    LEFT JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id;


    