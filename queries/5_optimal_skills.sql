 /* What are the most optimal skills for Data Analysts?
 - Skills that are both in high demand and highly paid.
*/

WITH skills_demand AS (
    SELECT 
        skills_dim.skill_id AS id,
        skills AS skill,
        COUNT(*) AS job_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id 
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_location LIKE '%Bengaluru%' AND
        job_title_short = 'Data Analyst' 
    GROUP BY skills_dim.skill_id
    ORDER BY job_count DESC
),
average_salary AS (
    SELECT 
        skills_dim.skill_id AS id,
        skills AS skill,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary
    FROM 
        job_postings_fact
    LEFT JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    LEFT JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE   
        salary_year_avg IS NOT NULL AND
        job_title_short = 'Data Analyst' AND
        job_location LIKE '%Bengaluru%'
        GROUP BY skills_dim.skill_id
        ORDER BY avg_salary DESC
)
SELECT 
    skills_demand.id,
    skills_demand.skill,
    job_count,
    avg_salary
FROM skills_demand
INNER JOIN average_salary ON skills_demand.id = average_salary.id
ORDER BY 
    skills_demand.job_count DESC,
    average_salary.avg_salary DESC   
LIMIT 25;