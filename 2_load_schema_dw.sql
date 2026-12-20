select '-- Step 1 Building the mart for customer data' as comment;
insert into company_dim(
    company_id, name
)

select company_id, name from read_csv('https://storage.googleapis.com/sql_de/company_dim.csv',
    AUTO_DETECT=true
);
select '-- Step 2 DW Load data' as comment;
insert into skills_dim(
    skill_id, skills, type
)
select skill_id, skills, type from read_csv('https://storage.googleapis.com/sql_de/skills_dim.csv',
    AUTO_DETECT=true
);
select '-- Step 3 DW Load data' as comment;
insert into job_postings_fact(
    job_id, company_id, job_title_short, job_title, job_location, job_via, job_schedule_type, job_work_from_home,
    search_location, job_posted_date, job_no_degree_mention, job_health_insurance, job_country,
    salary_rate, salary_year_avg, salary_hour_avg
)
select job_id, company_id, job_title_short, job_title, job_location, job_via, job_schedule_type, job_work_from_home,
    search_location, job_posted_date, job_no_degree_mention, job_health_insurance, job_country,
    salary_rate, salary_year_avg, salary_hour_avg from read_csv('https://storage.googleapis.com/sql_de/job_postings_fact.csv',
    AUTO_DETECT=true
);
SELECT '-- Step 4 DW Load data' AS comment;

INSERT INTO skills_job_dim (
    skill_id,
    job_id
)
SELECT skill_id, job_id
FROM read_csv(
    'https://storage.googleapis.com/sql_de/skills_job_dim.csv',
    AUTO_DETECT = true
);

select 'Company Dim Table' as table_name, count(*) as total_records from company_dim
union all
select 'Skills Dim Table' as table_name, count(*) as total_records from skills_dim
union all
select 'Job Postings Fact Table' as table_name, count(*) as total_records from job_postings_fact
union all
select 'Skills Job Dim Table' as table_name, count(*) as total_records from skills_job_dim;

-- Verify referential integrity (should return 0 for all queries)
SELECT '=== Referential Integrity Check ===' AS info;
SELECT 
    'Orphaned company_ids in job_postings_fact' AS check_type,
    COUNT(*) AS orphaned_count
FROM job_postings_fact 
WHERE company_id NOT IN (SELECT company_id FROM company_dim);

SELECT 
    'Orphaned skill_ids in skills_job_dim' AS check_type,
    COUNT(*) AS orphaned_count
FROM skills_job_dim 
WHERE skill_id NOT IN (SELECT skill_id FROM skills_dim);

SELECT 
    'Orphaned job_ids in skills_job_dim' AS check_type,
    COUNT(*) AS orphaned_count
FROM skills_job_dim 
WHERE job_id NOT IN (SELECT job_id FROM job_postings_fact);

-- Show sample data
SELECT '=== Company Dimension Sample ===' AS info;
SELECT * FROM company_dim LIMIT 5;

SELECT '=== Skills Dimension Sample ===' AS info;
SELECT * FROM skills_dim LIMIT 5;

SELECT '=== Job Postings Fact Sample ===' AS info;
SELECT * FROM job_postings_fact LIMIT 5;

SELECT '=== Skills Job Bridge Sample ===' AS info;
SELECT * FROM skills_job_dim LIMIT 5;