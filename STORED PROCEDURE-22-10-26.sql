/*  STORED PROCEDURE
A stored procedure is a named collection of SQL statements stored in a database 
and executed when called by a user, application or another permitted database routine.

In simple language, it is a reusable set of SQL instructions that 
the database can execute whenever we call it.

A stored procedure is prepared SQL code saved for reuse.
• It is useful when the same SQL operation is performed repeatedly.
• Parameters can be passed so the procedure can act on supplied values.
*/

/*
Why do businesses use stored procedures?
- Repetitive tasks: Run the same steps whenever required.
- Input parameters: Pass values such as an employee ID, number of top employees or transaction amount.
- Output parameters: Return a calculated result, such as a total number of hours or an updated balance.
- Multiple operations: Perform multiple SQL statements through one procedure call.
- Consistency: Apply the same business rules every time the procedure is called.
- Access control: With appropriate permissions, users can be allowed to execute 
  a procedure without receiving unrestricted access to underlying tables.
  
  
  A stored procedure is not the same as a SQL function. 
  A procedure is invoked using CALL in MySQL, while a stored function is used in expressions and 
  returns a value with RETURN.
*/

/*  SYNTAX
DELIMITER //
CREATE PROCEDURE procedure_name()
BEGIN
	-- SQL statement from here
END //

DELIMITER;
*/
DELIMITER //
CREATE PROCEDURE SHOW_ALL_TXNS()
BEGIN 
	SELECT * FROM PAYWISE.TRANSACTIONS;
END //
DELIMITER ;


CALL SHOW_ALL_TXNS();

delimiter &&
create procedure show_all_txn()
begin
select * from paywise.transactions;
end && delimiter ;
call show_all_txn();


/*
TERMS  												MEANING
1. CREATE PROCEDURE  					CREATE AND STORED THE PROCEDURE
2. CALL									RUN THE PROCEDURE
3. PARAMETER							VALUE PASSED INTO OR OUT OF THE PROCEDURE
4. IN									INPUT VALUE BY USER
5. OUT									OUTPUT VALUE BY USER
6. INOUT								VALUE BY USER AND MODIFIED BY PROCEDURE
7. BEGIN... END							MARK THE BLOCK CONTAINING PROCEDURE STATEMENT
8. DECLARE								CREATE LOACAL VARIABLE INSIDE A STORED PROGRAM
9. DELIMITER							CHANGE CLIENT SIDE STATEMENT ENDING MARKER WHILE DEFINE MULTI-STATEMENT ROUTINE
10. IF... THEN ... ELSE					APPLY CONDITIONAL LOGIC
11. SELECT... INTO						PLACES QUERY RESULT INTO VARIABLE
*/


/* Business case study 1: GameZone Esports & Creator Hub
This is a fictional gaming and creator company. It tracks employee shifts, 
working hours and rewards for its gaming operations team.
*/

/* Scenario: 01
A team leader wants to ask, “Show me the top three employees based on total hours worked.” 
Tomorrow the team leader may ask for the top five instead. 
We should not need to rewrite the entire query; we can pass the number as an input.
*/


-- USE BELOW DATABASE AND TABLES:
CREATE DATABASE gamezone_analytics;
USE gamezone_analytics;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    role VARCHAR(40) NOT NULL,
    hourly_rate DECIMAL(10,2) NOT NULL
);

CREATE TABLE work_logs (
    log_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    work_date DATE NOT NULL,
    hours_worked DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

INSERT INTO employees VALUES
(101, 'Dynamo', 'Game Tester', 300),
(102, 'Mortal', 'Streamer Support', 350),
(103, 'Carry', 'Video Editor', 400),
(104, 'Scout', 'Community Manager', 320),
(105, 'Payal', 'Tournament Analyst', 450),
(106, 'Mario', 'Game Tester', 300);

INSERT INTO work_logs VALUES
(1, 101, '2026-10-19', 6),
(2, 101, '2026-10-20', 7),
(3, 102, '2026-10-19', 8),
(4, 102, '2026-10-20', 6),
(5, 103, '2026-10-19', 9),
(6, 103, '2026-10-20', 8),
(7, 104, '2026-10-19', 5),
(8, 104, '2026-10-20', 7),
(9, 105, '2026-10-19', 8),
(10, 105, '2026-10-20', 9),
(11, 106, '2026-10-19', 4),
(12, 106, '2026-10-20', 6);

show tables;
select * from employees;
select * from work_logs;

describe employees;
desc work_logs;

-- find the top 3 employees spent most of hours 
SELECT 
    e.employee_id,
    e.employee_name,
    SUM(hours_worked) AS total_hours
FROM employees e
JOIN work_logs w
    ON e.employee_id = w.employee_id
GROUP BY e.employee_id, e.employee_name
ORDER BY total_hours DESC
LIMIT 3;









-- what if the limit changes simultaneously then ?????
-- let's try out the STORED PROCEDURE!!!!
delimiter //
create procedure top_employees(in num int)
begin
SELECT 
    e.employee_id,
    e.employee_name,
    SUM(hours_worked) AS total_hours
FROM employees e
JOIN work_logs w
    ON e.employee_id = w.employee_id
GROUP BY e.employee_id, e.employee_name
ORDER BY total_hours DESC
LIMIT num ;
end // delimiter ;

call top_employees(5);

-- THIS IS TODAYS MAIN TOPIC STORED PROCEDURE


-- EMPID,EMP NAME,DEPT,WR HRS-5 EMPLOYEES

-- TOP 3 EMPLOYEE COUNT IN TERMS OF WORKING HRS

-- select emp_name,emp_id,
-- sum(hours_worked) as total_hours
-- from employees group by employee_id,
-- order by total_hours desc
-- limit 3;








