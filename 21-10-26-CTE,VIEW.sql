
CREATE DATABASE DMart_analytics;
USE DMart_analytics;
show tables;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(40)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    unit_price DECIMAL(10,2),
    sale_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(101, 'Oggy', 'Pune'),
(102, 'Shinchan', 'Mumbai'),
(103, 'Doraemon', 'Pune'),
(104, 'Ninja Hatori', 'Nashik'),
(105, 'Patlu', 'Mumbai'),
(106, 'Pikachu', 'Pune'),
(107, 'Chota Bheem', 'Nashik');

INSERT INTO sales VALUES
(1001, 101, 'Rice Bag', 'Grocery', 2, 1200, '2026-10-01'),
(1002, 101, 'Cooking Oil', 'Grocery', 3, 500, '2026-10-03'),
(1003, 102, 'Mixer Grinder', 'Appliance', 1, 4500, '2026-10-04'),
(1004, 103, 'Rice Bag', 'Grocery', 5, 1200, '2026-10-05'),
(1005, 103, 'Pressure Cooker', 'Kitchen', 1, 2500, '2026-10-06'),
(1006, 104, 'Cooking Oil', 'Grocery', 4, 500, '2026-10-07'),
(1007, 104, 'Mixer Grinder', 'Appliance', 2, 4500, '2026-10-08'),
(1008, 105, 'Pressure Cooker', 'Kitchen', 3, 2500, '2026-10-09'),
(1009, 101, 'Mixer Grinder', 'Appliance', 1, 4500, '2026-10-10'),
(1010, 102, 'Rice Bag', 'Grocery', 3, 1200, '2026-10-11'),
(1011, 106, 'Cooking Oil', 'Grocery', 2, 500, '2026-10-12'),
(1012, 106, 'Pressure Cooker', 'Kitchen', 2, 2500, '2026-10-13');
 
select * from customers;
select * from sales;

-- SHOW CUSTOMERS TOTAL SPEND WHOSE SALES IS MORE THAN 5000 USING JOINS
select 
c.customer_name,
c.customer_id,
sum(quantity*unit_price) as total_spend
from customers c
join sales s
on c.customer_id=s.customer_id
group by c.customer_id
having sum(s.quantity*s.unit_price) >1000;

-- IN SUBQUERY
select 
c.customer_name,c.customer_id from customers c
where customer_id in (select customer_id from sales
group by customer_id
having sum(quantity * unit_price) >5000);

-- CTE--COMMON TABLE EXPRESSIONS
with customer_spending as(
select customer_id,sum(quantity*unit_price)as total_spend from sales
group by customer_id)
select c.customer_id,c.customer_name,cs.total_spend from customers c
inner join customer_spending cs
on c.customer_id=cs.customer_id
where cs.total_spend > 5000;


select * from sales;

-- DISPLAY ALL RECORDS FROM GROCERY CATEGORY MORE THAN 1000 SPENDING

with customer_spending as(
select customer_id,sum(quantity*unit_price),category as total_spend from sales
group by category,customer_id)
select c.customer_id,c.customer_name,cs.total_spend,cs.category from customers c
inner join customer_spending cs
on c.customer_id=cs.customer_id
where cs.total_spend > 1000 and cs.category='Grocery';

-- VIEW---ANOTHER TOPIC
select * from vw_sales_report;

create view vw_sales_report as (select sale_id,product_name,category, (quantity*unit_price)
as total_spend
from sales);

-- create view of customer name,total spend and category
create view vw_sales_report as (select customer_name,category,(quantity*unit_price)
as total_spend
from sales
inner join 
);

-- CASE WHEN
-- FOR MULTIPLE CONDITION NOTHING BUT LIKE IF ELSE CONDITION

-- SYNTAX()

-- select column_name,
--         CASE
-- 		   WHEN CONDITION_1 THEN RESULT_1
--            WHEN CONDITION_2 THEN RESULT_2
--            ELSE DEFAULT_RESULT
--            END AS LABELING_SALES
-- 	FROM TABLE_NAME;

-- when we group by we need to group by non aggregated function
select sale_id,sum(quantity * unit_price) as total_spending,
case
 when sum(quantity * unit_price) >3000 then 'HIGH SALES'
 when sum(quantity * unit_price)>=1500 then 'AVERAGE SALES'
 else 'LOW SALES'
 end as sales_labelling 
 from sales
 group by sale_id;
 
 use world;
 show tables;
 select * from city;
 
 -- QUESTION1)
 
--  5 se jyada-very high 2.5-high >=9000000--avewrage  60 lk--mid average 50 lakh--average and then by default up to mark

