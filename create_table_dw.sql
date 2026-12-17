DROP TABLE IF EXISTS skills_job_dim;
DROP TABLE IF EXISTS job_postings_fact;
DROP TABLE IF EXISTS company_dim;
DROP TABLE IF EXISTS skills_dim;



CREATE TABLE company_dim(
    company_id INT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE skills_dim(
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(255) ,
    type VARCHAR(255) 
);

CREATE TABLE job_postings_fact(
    job_id              INT PRIMARY KEY,
    company_id          INT ,
    job_title_short     VARCHAR(255) ,
    job_title           VARCHAR(255),
    job_location        VARCHAR(255) ,
    job_via             VARCHAR(255) ,
    job_schedule_type   VARCHAR(255) ,
    job_work_from_home  BOOLEAN ,
    search_location     VARCHAR(255) ,
    job_posted_date     TIMESTAMP ,
    job_no_degree_mention BOOLEAN ,
    job_health_insurance_mention BOOLEAN ,
    job_country VARCHAR(255) ,
    salary_rate VARCHAR(255) ,
    salary_year_avg DOUBLE ,
    salary_hour_avg DOUBLE ,
    FOREIGN KEY (company_id) REFERENCES company_dim(company_id)
);

CREATE TABLE skills_job_dim(
    skill_id INT ,
    job_id INT ,
    PRIMARY KEY (skill_id, job_id),
    FOREIGN KEY (skill_id) REFERENCES skills_dim(skill_id),
    FOREIGN KEY (job_id) REFERENCES job_postings_fact(job_id)
);

SHOW TABLES;