/*
1. What are the most in-demand skills?
    - Identify the top 10 in-demand skills for data engineers
    - Focus on remote job postings
    - Why? Retrieves the top 10 skills with the highest demand in the remote job market, providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT 
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer' AND jpf.job_work_from_home = True
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/*
Here's the breakdown of the most demanded skills for data engineers:

- SQL and Python are the most sought-after skills, with 29,221 and 28,776 job postings respectively. 
- Cloud platforms like AWS and Azure also show significant demand, with 17,823 and 14,143 postings. 
- Other notable skills include Spark, Airflow, Snowflake, Databricks, Java, GCP, and more. 

This information is crucial for data engineers looking to enhance their skill set to align with market demand.

Key Takeaways:
1. SQL and Python are essential skills for data engineers, with the highest demand in remote job postings.
2. Cloud platforms (AWS, Azure, GCP) are also highly valued, indicating the importance of cloud computing knowledge in the data engineering field.
3. Skills related to big data processing (Spark, Airflow) and data warehousing (Snowflake, Databricks) are also in demand, highlighting the need for expertise in handling large-scale data systems.

┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns
*/