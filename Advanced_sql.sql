SELECT * 
FROM 
    (SELECT * 
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 2
    AND job_title_short = 'Data Analyst'
    AND job_location = 'New York, NY') AS february_jobs
;



WITH cte_february_jobs AS (
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 2
    AND job_title_short = 'Data Analyst'
    AND job_location = 'New York, NY') -- CTE definition ends here

SELECT * FROM cte_february_jobs;


SELECT 
    company_id,
    name AS company_name 
FROM 
    company_dim
WHERE
    company_id IN (
        SELECT company_id 
        FROM job_postings_fact
        WHERE job_no_degree_mention = true
        ORDER BY company_id
    );