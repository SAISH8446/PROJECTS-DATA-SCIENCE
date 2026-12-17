CREATE DATABASE profile_analytics;
USE profile_analytics;

CREATE TABLE linkedin_profiles (
    profile_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    headline VARCHAR(150),
    city VARCHAR(50),
    country_code VARCHAR(5),
    current_role VARCHAR(80),
    industry VARCHAR(60),
    experience_years DECIMAL(4,1),
    expected_salary DECIMAL(12,2),
    profile_created_at DATETIME,
    last_active_at DATETIME,
    skills VARCHAR(255),
    profile_url VARCHAR(150),
    email VARCHAR(120),
    connection_count INT,
    endorsements INT,
    profile_status VARCHAR(20)
);

INSERT INTO linkedin_profiles VALUES
(1, ' Aarav Sharma ', 'Data Analyst | SQL | Power BI',
 'Pune', 'IN', 'Data Analyst', 'Technology', 3.5, 900000,
 '2023-01-15 10:30:00', '2026-10-08 09:15:00',
 'SQL, Power BI, Excel', '/in/aarav-sharma', 'aarav.sharma@example.com',
 850, 45, 'Active'),

(2, 'riya patel', 'Aspiring Data Scientist',
 'Mumbai', 'IN', 'Data Scientist', 'Technology', 2.0, 1200000,
 '2024-03-10 12:00:00', '2026-10-07 18:30:00',
 'Python, SQL, Machine Learning', '/in/riya-patel', 'riya.patel@example.com',
 620, 38, 'Active'),

(3, 'KABIR SINGH', 'Senior Software Engineer',
 'Bengaluru', 'IN', 'Software Engineer', 'Technology', 7.0, 2400000,
 '2020-06-22 08:45:00', '2026-10-09 08:00:00',
 'Java, SQL, Cloud', '/in/kabir-singh', 'kabir.singh@example.com',
 1800, 125, 'Active'),

(4, 'Ananya Rao', 'HR Business Partner',
 'Hyderabad', 'IN', 'HR Manager', 'Human Resources', 6.0, 1800000,
 '2021-02-11 11:15:00', '2026-09-30 16:00:00',
 'Recruitment, Excel, Communication', '/in/ananya-rao',
 'ananya.rao@example.com', 950, 67, 'Active'),

(5, 'Dev Mehta', 'Digital Marketing Specialist',
 'Delhi', 'IN', 'Marketing Analyst', 'Marketing', 4.0, 1100000,
 '2022-09-05 14:00:00', '2026-10-06 13:20:00',
 'SEO, Analytics, Campaigns', '/in/dev_mehta', 'dev.mehta@example.com',
 740, 52, 'Active'),

(6, '  sara khan', 'Business Analyst | Agile',
 'Pune', 'PK', 'Business Analyst', 'Consulting', 5.5, 1500000,
 '2021-07-19 09:30:00', '2026-10-01 10:00:00',
 'SQL, Jira, Requirements', '/in/sara-khan', 'sara.khan@example.com',
 1100, 78, 'Active'),

(7, 'Ishaan Verma', 'Fresh Graduate | Python',
 'Jaipur', 'IN', 'Junior Developer', 'Technology', 0.5, 450000,
 '2025-01-20 17:00:00', '2026-08-15 12:00:00',
 'Python, Git, SQL', '/in/ishaan-verma', 'ishaan.verma@example.com',
 210, 8, 'Inactive'),

(8, 'Meera Joshi', 'Power BI Developer',
 'Pune', 'IN', 'BI Developer', 'Analytics', 3.0, 1050000,
 '2023-08-14 10:10:00', '2026-10-08 15:45:00',
 'Power BI, DAX, SQL', '/in/meera-joshi', 'meera.joshi@example.com',
 980, 61, 'Active'),

(9, 'Yash Kulkarni', 'Cloud Solutions Architect',
 'Mumbai', 'IN', 'Cloud Architect', 'Technology', 9.0, 3200000,
 '2019-04-03 09:00:00', '2026-10-09 07:30:00',
 'AWS, Azure, Python', '/in/yash-kulkarni', 'yash.kulkarni@example.com',
 2400, 190, 'Active'),

(10, 'NEHA DESAI ', 'Financial Data Analyst',
 'Ahmedabad', 'IN', 'Data Analyst', 'Finance', 4.5, 1300000,
 '2022-11-12 15:30:00', '2026-09-20 14:00:00',
 'Excel, SQL, Tableau', '/in/neha-desai', 'neha.desai@example.com',
 690, 43, 'Active'),

(11, 'Arjun Nair', 'Product Manager',
 'Chennai', 'IN', 'Product Manager', 'Technology', 8.0, 2800000,
 '2020-10-08 13:00:00', '2026-10-05 11:00:00',
 'Product Strategy, SQL, Agile', '/in/arjun-nair', 'arjun.nair@example.com',
 1600, 105, 'Active'),

(12, 'Zoya Ali', 'UX/UI Designer',
 'Kolkata', 'BD', 'UX Designer', 'Design', 3.0, 950000,
 '2023-05-16 10:00:00', '2026-09-25 09:30:00',
 'Figma, Research, Prototyping', '/in/zoya-ali', 'zoya.ali@example.com',
 560, 29, 'Active'),

(13, 'Vihaan Shah', 'Data Engineer',
 'Bengaluru', 'IN', 'Data Engineer', 'Technology', 5.0, 1900000,
 '2021-12-01 16:45:00', '2026-10-08 20:00:00',
 'Python, SQL, Spark', '/in/vihaan.shah', 'vihaan.shah@example.com',
 1250, 84, 'Active'),

(14, 'Aditi Sen', 'Operations Executive',
 'Pune', 'IN', 'Operations Analyst', 'Operations', 2.5, 800000,
 '2024-06-21 11:00:00', '2026-07-01 08:30:00',
 'Excel, Reporting, Communication', '/in/aditi-sen', NULL,
 430, 21, 'Inactive'),

(15, 'Rohan Das', 'Cybersecurity Analyst',
 'Hyderabad', 'IN', 'Security Analyst', 'Cybersecurity', 4.0, 1600000,
 '2022-02-18 14:30:00', '2026-10-04 17:00:00',
 'Linux, Security, Python', '/in/rohan-das', 'rohan.das@example.com',
 890, 72, 'Active'),

(16, 'Priya Menon', 'Data Science Intern',
 'Kochi', 'IN', 'Data Science Intern', 'Analytics', 1.0, 500000,
 '2025-04-10 09:00:00', NULL,
 'Python, Statistics, SQL', '/in/priya-menon', 'priya.menon@example.com',
 180, 6, 'Active'),

(17, 'Kabir Verma', 'Sales Operations Lead',
 'Delhi', 'IN', 'Sales Analyst', 'Sales', 6.5, 1700000,
 '2020-12-12 12:15:00', '2026-10-02 12:30:00',
 'CRM, Excel, SQL', '/in/kabir-verma', 'kabir.verma@example.com',
 1350, 93, 'Active'),

(18, 'Nisha Rao', 'Product Data Analyst',
 'Mumbai', 'IN', 'Data Analyst', 'Technology', 2.5, 1000000,
 '2024-01-08 10:45:00', '2026-10-07 09:10:00',
 'SQL, Python, Product Analytics', '/in/nisha-rao',
 'nisha.rao@example.com', 780, 48, 'Active');
 select * from linkedin_profiles;  
 select * from profile_analytics.linkedin_profiles;  --  SECOND METHOD TO SHOW TABLES
 
-- Q1)--  SHOW ALL THE RECORDS FROM TECHNOLOGY DEPARTMENT ONLY.
select * from linkedin_profiles where industry ='Technology';
select * from linkedin_profiles where industry='Technology';

-- COUNT TOTAL PROFILE ID
select count(profile_id)from linkedin_profiles as job_seeker_in_tech where industry='technology';
-- THIS IS COUNT(COLUMN NAME)

-- Q2)FIND THE PROFILES WHO HAS WORK EXPERIENCE MORE THAN 5 YEARS AND SALARY EXPECTATION IS HIGHER THAN 150000
select full_name,experience_years,expected_salary 
from
linkedin_profiles 
where experience_years>5 
and expected_salary >150000;

select full_name,city from linkedin_profiles where experience_years>5 and expected_salary>150000;

-- UNIQUE INDUSTRY
select distinct(industry) from linkedin_profiles;
-- SUM (EXPECTED SALARY)
select industry,sum(expected_salary) as totalexpectedsalary from linkedin_profiles group by industry;

-- Q3)SHOW TOTAL OF EXPECTED SALARY BY INDUSTRY.
select distinct(industry) from linkedin_profiles;
select industry,sum(expected_salary)
 as total_expected_salary 
from linkedin_profiles 
 group by industry
 order by total_expected_salary desc
 limit 5
 offset 2; --  ... OUTPUT CHANGES IT LIMITS TOP 5 BUT IN OFFSET IT ADDS LAST ONE

select * from linkedin_profiles;

-- Q4)  FIND MAX SALARY AND 2ND HIGHEST SALARY....INTERVIEW POINT OF VIEW
select distinct expected_salary
from linkedin_profiles 
order by expected_salary desc
limit 1 offset 1;


-- select sum[sql] dept from EMP
-- GROUP BY DEPT
-- HERE SUM IS AGGREGATED COLUMN AND DEPT IS NOT AGGREGATED COLUMN..

-- show top 3 highest expected salaries
select industry,expected_salary from linkedin_profiles order by expected_salary desc
limit 3 offset 1;










































