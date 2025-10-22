
-- --Question: What are the top-paying data analyst jobs in Bangalore?

SELECT
    job_id AS id,
    job_title AS title,
    name AS company,
    job_location,
    job_schedule_type AS type,
    salary_year_avg AS salary,
    job_posted_date:: DATE AS date
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    job_title_short = 'Data Analyst' AND
    job_location LIKE '%Bengaluru%' AND
    salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;

