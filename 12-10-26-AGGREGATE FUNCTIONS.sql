-- JAVA---RELEASED IN 1991
-- PYTHON---RELEASED IN 1996

-- SQL INDEX STARTS FROM 1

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
 
 select * from profile_analytics.linkedin_profiles;
 
 -- show all the records from technology INDUSTRIES only.
 SELECT * FROM LINKEDIN_PROFILES WHERE INDUSTRY = 'TECHNOLOGY';
 
 
 /* Find the profiles who has work experience more than 5 years 
 and salary expectation  is higher than 150000*/
 SELECT FULL_NAME, CITY FROM LINKEDIN_PROFILES
 WHERE EXPERIENCE_YEARS > 5 AND EXPECTED_SALARY > 150000;
 
SELECT DISTINCT(INDUSTRY) FROM LINKEDIN_PROFILES;
 -- show total of expected salary by indusrty.
 SELECT INDUSTRY, SUM(EXPECTED_SALARY) AS TotalExpectedSalary FROM LINKEDIN_PROFILES 
GROUP BY INDUSTRY;
 
 -- show all unique industries from the table
 
 -- show top 3 highest expected salaries
 select expected_salary from linkedin_profiles 
 order by expected_salary desc
 limit 3;
 
 
 
 select expected_salary from linkedin_profiles
 order by expected_salary desc
 limit 3;
 
 
 
 -- show bottom 3 of highest salaries
  select expected_salary from linkedin_profiles 
 order by expected_salary desc
 limit 3;
 
 
 -- show top 5 highest expected salaries
  select industry, expected_salary from linkedin_profiles 
 order by expected_salary desc
 limit 5 offset 1;
 
 
 
 
 -- show bottom 3 of highest salaries
select expected_salary from linkedin_profiles 
order by expected_salary
limit 3;
 
 -- show top 5 highest expected salaries but from rank 2
 
 
 -- show top 5 highest expected salaries but from rank 3

 
 
 -- find 2nd highest expected salary from the table
select distinct expected_salary from linkedin_profiles 
order by expected_salary desc
limit  1 offset 1;


/*
AGGREGATE FUNCTION:
1. COUNT()     - COUNT ROWS OR NON-NULL VALUES
2. SUM()       - ADD NUMERIC VALUES
3. AVG()       - CALCULATES AVERAGE / MEAN 
4. MIN()       - FINDS MINIMUM
5. MAX()       - FINDS MAXIMUM
6. ROUND()     - ROUNDS NUMBER 
7. ABS()       - RETURNS THE ABSOLUTE VALUES
8. FLOOR()     - ROUNDS DOWNWARD TO AN INTEGER
9. CEIL()      - ROUNDS UPWARD TO AN INTEGER
10. MOD()      - RETURNS THE REMINDER
11. COALESCE() - RETURNS THE FIRST NON-NULL EXPRESSION
12. NULLIF()   - RETURNS NULL IF TWO EXPRESSIONS MATCH
*/
 
 /*
 THE RECRUITMENT MANAGER WANTS TO UNDERSTAND SALARY EXPECTATIONS, PROFESSIONAL EXPERIENCE AND
 MOST COMMON INDUSTRIES INSTEAD OF OPENING PROFILES ONE BY ONE.
 CAN YOU MAKE THE REPORT AS TOTAL PROFILES, PROFILES WITH SALARY, AVERAGE SALARY,
 MINIMUM SALARY, MAXIMUM SALARY, TOTAL EXPECTED SALARY?
 */
select count(*) as total_profiles,count(expected_salary) `Profiles with salary`,
round(avg(expected_salary),0) AVERAGE_SALARY,
min(expected_salary) lowest_salary,
max(expected_salary) highest_salary,
sum(expected_salary) total_expected_salary
from linkedin_profiles;
 
 
 -- COMPARE SALARY EXPECTATION FOR DATA ANALYSTS, DATA SCIENTIST, SOFTWARE ENGINEERS AND OTHERS FIND PROFESSIONAL ABOVE SALARY TARGET 15,00,000
 SELECT FULL_NAME,CURRENT_ROLE, COUNT(*) AS PROFILE_COUNT, AVG(EXPECTED_SALARY) AS AVERAGE_SALARY,
 MAX(EXPECTED_SALARY) AS HIGHEST_SALARY FROM LINKEDIN_PROFILES
 GROUP BY CURRENT_ROLE ORDER BY AVERAGE_SALARY DESC;
 
 select current_role,round(avg(expected_salary),2),max(expected_salary)
 from linkedin_profiles
 group by current_role;
 
select full_name,current_role,avg(expected_salary),max(expected_salary) 
from linkedin_profiles
group by current_role,full_name;
 
-- TOP 3 SALARIES
select current_role, round(avg(expected_salary),2) as average_salary,
max(expected_salary) as highest_salary
from linkedin_profiles
group by current_role order by max(expected_salary) desc
limit 3;


-- HIGHEST SALARY
select current_role, round(avg(expected_salary),2), max(expected_salary)
from linkedin_profiles
group by current_role order by max(expected_salary) desc
limit 1
offset 0;

 
 -- FIND PROFESSIONALS ABOVE SALARY RATE OF 15,00,000.
 SELECT FULL_NAME, CURRENT_ROLE, EXPECTED_SALARY,  
ABS(EXPECTED_SALARY - 1500000) AS PAR_TARGET_SALARY
 FROM LINKEDIN_PROFILES
 WHERE EXPECTED_SALARY IS NOT NULL;
 
 -- HANDLE MISSING INFORMATION
 SELECT FULL_NAME, EMAIL, LAST_ACTIVE_AT FROM LINKEDIN_PROFILES;
 SELECT FULL_NAME, COALESCE(EMAIL, 'EMAIL NOT PROVIDED') AS `EMAIL STATUS`,
 COALESCE(LAST_ACTIVE_AT, 'NOT RECORDED') AS `ACTIVITY STATUS`
 FROM LINKEDIN_PROFILES;
 
 
 -- COALESCE---->    
 
 /*ASSIGNMENT ON AGGREGATE FUNCTION:
 1. COUNT TOTAL PROFILES AND NUMBER OF PROFILES THAT HAVE EMAIL ADDRESS


 
 2. FIND AVERAGE, MINIMUM, MAXIMUM OF EXPECTED SALARY, ROUNDED BY 2 DECIMAL PLACES.alter
 3. CALCULATE AVERGAE EXPECTED SALARY AND TOTAL NUMBER OF PROFILES FOR EACH CURRENT ROLE, 
	DISPLAY THE HIGHEST AVERAGE SALARY FIRST.
 4. FIND INDUSTRIES WHOSE AVERAGE EXPECTED SALARY IS GREATER THAN 15,00,000. 
	SHOW INDUSTRY, PROFILE COUNT AND AVERAGE SALARY.
 */
 
 
 
 
--   1. COUNT TOTAL PROFILES AND NUMBER OF PROFILES THAT HAVE EMAIL ADDRESS
SELECT
COUNT(*) AS total_profiles,
COUNT(email) AS no_profiles_with_email
FROM linkedin_profiles;
 
-- 2. FIND AVERAGE, MINIMUM, MAXIMUM OF EXPECTED SALARY, ROUNDED BY 2 DECIMAL PLACES.alter
SELECT
    ROUND(AVG(expected_salary), 2) AS average_salary,
    ROUND(MIN(expected_salary), 2) AS minimum_salary,
    ROUND(MAX(expected_salary), 2) AS maximum_salary
FROM linkedin_profiles;

--  3. CALCULATE AVERAGE EXPECTED SALARY AND TOTAL NUMBER OF PROFILES FOR EACH CURRENT ROLE, 
-- 	DISPLAY THE HIGHEST AVERAGE SALARY FIRST.


select
current_role,
ROUND(AVG(expected_salary), 2) AS average_expected_salary,
COUNT(*) AS total_profiles
FROM linkedin_profiles
GROUP BY current_role
ORDER BY average_expected_salary DESC;

-- FIND INDUSTRIES WHOSE AVERAGE EXPECTED SALARY IS GREATER THAN 15,00,000. 
-- SHOW INDUSTRY, PROFILE COUNT AND AVERAGE SALARY.





 -- DATE AND TIME FUNCTIONS:
 /* BUSINESS CASE:
 THE RECRUITER PLATFORM WANNTS TO KNOW WHEN PROFESSIONALS ARE JOINED, 
 WHEN THEY WERE LAST ACTIVE AND HOW MANY DAYS HAVE PASSED SINCE THEIR PROFILE CREATED
 */
 
 /*
 FUNCTIONS				  DEFINITION							USE-CASE
 1. YEAR()           - EXTRACT YEARS                    - ANNUAL PROFILE REGISTARTION
 2. MONTH()          - EXTRACT MONTH NUMBER			    - MONTHLY REPORTS
 3. DAY()		     - EXTARCT DAY OF MONTH			    - DAILY ACTIVITY
 4. MONTHNAME()      - RETURN MONTH NAME	alter		- READABLE DASHBOARD
 5. DAYNAME()	     - RETURN WEEKDAY					- ACTIVITY BY WEEKDAY
 6. DATE()		     - EXTRACT DATE (YYYY-MM-DD)		- REMOVE TIME FOR DATE - ONLY REPORTS
 7. DATE_FORMAT()    - FORMAT DATE/TIME AS TEXT		    - REPORT PRESENATATION
 8. DATEDIFF()		 - DIFFERENCE IN DAYS				- PROFILE AGE IN DAYS
 9. TIMESTAMPDIFF()	 - DIFFERENCE IN CHOOSEN UNITS	    - ACCOUNT AGE IN MONTHS OR YEARS
 10. LAST_DAY()		 - LAST DAY OF MONTH				- MONTH END REPORTING
 11. STR_TO_DATE()   - CONVERTED FORMATTED TEXT TO DATE - IMPORTS DATE FROM TEXT FILE
 */
 
 -- SHOW THE DATE, MONTH NAME, YEAR AND DAY NAME WITH NAME OF THE JOB-SEEKER.
 -- select * from linkedin_profiles;
 select full_name, date(profile_created_at)as dateofjoining,
 monthname(profile_created_at) as monthofjoining,
year(profile_created_at) as yearofjoining,
dayname(profile_created_at) as joiningDay
from linkedin_profiles;

 
 -- CALCULATE THE PROFILE AGE OF EVERY JOB-SEEKER
 
 SELECT FULL_NAME, PROFILE_CREATED_AT, 
 DATEDIFF('2026-10-13', DATE(PROFILE_CREATED_AT)) AS PROFILE_AGE_DAYS
 FROM LINKEDIN_PROFILES
ORDER BY PROFILE_AGE_DAYS DESC;
-- curdate() is also introduced here where current date is shown....
 
 -- SHOW ME TOP 3 PROFESSIONALS WHO HAVE INVESTED MORE DAYS WITH LINKEDIN PLATFORM
  SELECT FULL_NAME, PROFILE_CREATED_AT, 
 DATEDIFF('2026-10-12',
 DATE(PROFILE_CREATED_AT)) 
 AS PROFILE_AGE_DAYS
 FROM LINKEDIN_PROFILES 
 ORDER BY PROFILE_AGE_DAYS limit 3; 
 
 -- FIND THE PROFILES INACIVE FOR MORE THAN 30 DAYS
 SELECT FULL_NAME, LAST_ACTIVE_AT
 FROM LINKEDIN_PROFILES
 WHERE LAST_ACTIVE_AT < DATE_SUB('2026-10-8', INTERVAL 6 HOUR)-- ....interval-condition based
 OR LAST_ACTIVE_AT IS NOT NULL
 order by last_active_at;
 -- DATE_SUB()-->DAY,MONTH,YEAR EXTRACTION
 
--  NULL NEVER CHANGES ITS PROPERTIES
 
 -- ROUND IS USED AT LAST AND ABS IS USED FIRST IN SQL
 
 
 -- OR IS USED BECAUSE ONLY ONE CONDITION WE WORK ON
 
 -- CREATE A REPORT SHOWING MONTH END REPORTING OF EVERY PROFESSIONALS
 SELECT FULL_NAME, LAST_DAY(PROFILE_CREATED_AT) AS REGISTRATION_MONTH_END,
 DATE_FORMAT(PROFILE_CREATED_AT, '%d-%m-%Y') as formatted_date
 from linkedin_profiles;
 
SELECT * FROM LINKEDIN_PROFILES;


-- TEXT FUNCTIONS:
/*
1. CONCAT()			- COMBINES STRINGS
2. CONCAT_WS()		- COMBINE STRINGS WITH SEPERATOR
3. UPPER()			- CONVERTS TEXT INTO UPPERCASE
4. LOWER()			- CONVERTS TEXT INTO LOWERCASE
5. TRIM()			- REMOVES LEADING AND TRAILING SPACES / WHITESPACES
6. LENGTH()			- RETURNS BYTE LENGTH
7. CHAR_LENGTH		- RETURNS CHARACTER COUNTS
8. SUBSTRING()		- EXTRACT PART OF STRING
9. LEFT()			- EXTRACT CHARACTERS FROM THE BEGINNING
10. RIGHT()			- EXTRACT CHARACTERS FROM THE END
11. LOCATE()		- FIND SUBSTRING'S POSITION, 
					  it locates 0 when search item not found.
                      NOTE - case sensitivity may vary   ....VERY IMPORTANT...
12. REPLACE()		- REPLACE TEXT
13. REVERSE()		- REVERSES TEXT
*/
 
 -- CLEAN PROFILE NAMES AND SHOW IN CAPITAL AND LOWERCASE AS WELL WITH REMOVING EXTRA SPACES.
 select upper(full_name) as capital_name,
 lower(full_name) as smallcase_name,
 trim(full_name) name_clear from linkedin_profiles;
 
 -- BUILD A RECRUITER FRIENDLY PROFILE TO SEE REQUIRED DETAILS IN FOLLOWING FORMAT:
 --  		Aarav Sharma | Data Analyst | Pune
select concat_ws(' | ', trim(full_name), current_role, city) as professional_summary
from linkedin_profiles;

select concat_ws('|',trim(full_name),current_role,city)as professional_summary from linkedin_profiles;


 -- Insepct the SQL skills from the table 
 select  trim(full_name) as full_name, skills, char_length(skills) as skills_char_count,
 locate('SQL', skills) as SQL_position, 
 replace(skills, ', ', ' | ') as formmatted_skills from linkedin_profiles;
--  I WANT ONLY OF SQL
 




 
 
 -- IMPORTANT)
 -- SKILLSET SQL
 select full_name from linkedin_profiles where locate('SQL',skills);
 
 -- FULLNAME AND EXPECTED SALARY WITH SKILLS AS PYTHON
 select full_name,expected_salary,skills,abs((expected_salary-900000)) 
 as difference
 from linkedin_profiles
 where locate('Python',skills);
 
 -- locate the professional who don't have SQL skillset in their profile
 
 
 
 -- REGULAR EXPRESSIONS (REGEX)
 /* BUSINESS CASE
 THE DATA-QUALITY TEAM WANTS TO FLAG SUSPICIOUS EMAIL ADDRESSES, INCONSITENT PROFILE URL FORMAT,
 AND MALFORMED COUNTRY CODES BEFORE THE DATA USED IN REPORTING.
 
 -- REGEX CHECKS WHETHER TEXT MATCHES A DEFINED PATTERN
 -- IN MySQL ALWAYS USE REGEXP ✔️    and   NOT REGEX ❌  
 */
 
 /* COMMON REGEX PATTERN
 1. ^		- STARTS OF THE STRING
 2. $		- END OF THE STRING
 3. [A-Z]	- UPPERCASE ENGLISH LETTER
 4. [a-z]   - LOWERCASE ENGLISH LETTER
 5. [0-9]	- DIGITS
 6. +		- ONE OR MORE REPETITIONS
 7. {2}		- EXACTLY TWO REPETITIONS
 8. [^...]  - CHARACTER OUTSIDE THE SPECIFIC SET 
 */
 select full_name, email from linkedin_profiles;


-- VALIDATE THE PROFILE URL FORMAT
select full_name, profile_url from linkedin_profiles
where profile_url  regexp '^/in/[A-Za-z0-9_-]+$';

-- Correct the email addresses from the table as gmail
update linkedin_profiles set email = replace(email, '@gmail.com', '@outlook.com')
where email regexp '@gmail.com$';

select * from linkedin_profiles;

-- FLAG COUNTRY CODE THAT DON'T MATCH THE EXPECTED FORMAT
select full_name, country_code from linkedin_profiles 
where country_code is not null 
and 
country_code not regexp '^[A-Z]{2}$';

SELECT * FROM linkedin_profiles;

     --  EVENING BATCH
-- SELECT FULL NAME FROM LINKEDIN PROFILES WHO ARE DATA ANALYST AND EXPECTED SALARY IS MORE THAN 1000000
select full_name from linkedin_profiles
where current_role='Data Analyst'
and expected_salary>1000000
and expected_salary is not null;

select full_name from linkedin_profiles
where current_role='Data Analyst'
and expected_salary>1000000
and expected_salary is not null;

select full_name from linkedin_profiles
where current_role='Data Analyst'
order by expected_salary>1000000 DESC;

-- 2)
select full_name,email,last_active_at from linkedin_profiles;

-- 3)NAME OF PROFESSIONAL WHO HAVENT PROVIDED ANY EMAIL
select
count(*) as total_count_of_not_provided_email 
from linkedin_profiles 
where email is null;


-- FIND PROFESSIONALS ABOVE SALARY RATE OF 15,00,000
select full_name,current_role,expected_salary,
-- if we do not use absolute function so in this case scenario it will become negative to positive.
abs(expected_salary - 1500000) as par_from_salary
from linkedin_profiles
where expected_salary is not null;


select * from linkedin_profiles;



