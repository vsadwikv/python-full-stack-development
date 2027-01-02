show databases;
use pfs_10;
show tables;
CREATE TABLE Projects (
 id INT,
 name VARCHAR(100),
 assignedto VARCHAR(100),
 start DATE,
 end DATE
 );

INSERT INTO Projects VALUES
 (1, 'Website Revamp', 'Alice', '2024-01-15', '2024-03-01'),
 (2, 'Mobile App', 'Bob', '2024-02-01', NULL),
 (3, 'Data Migration', NULL, NULL, NULL),
 (4, 'SEO Optimization', 'Eve', '2024-03-10', '2024-04-20'),
 (5, 'Cloud Migration', NULL, '2024-03-15', NULL),
 (6, 'ERP Development', 'John', '2024-04-01', NULL),
 (7, 'CRM Upgrade', NULL, NULL, NULL),
 (8, 'Inventory System', 'David', '2024-05-10', '2024-06-25'),
 (9, 'Online Portal', 'Sophia', '2024-06-15', NULL),
 (10, 'Security Audit', NULL, '2024-07-01', NULL),
 (11, 'AI Chatbot', 'James', NULL, NULL),
 (12, 'Payroll System', 'Emma', '2024-08-01', '2024-09-10'),
 (13, 'Hospital Management', NULL, NULL, NULL),
 (14, 'Student Portal', 'Michael', '2024-09-05', NULL),
 (15, 'Banking Application', NULL, '2024-10-01', NULL);

select * from projects;

-- 1. get all the projects that are not assigned to anyone
select * from projects where assignedto is null;
-- 2. get all projects that have not started yet:
select * from projects where start is null;
-- 3. get all projects that have been completed
select * from projects where end is not null;
-- 4. get all projects with an assigned team member
select * from projects where assignedto is not null;

# Task:
# Updation:
desc projects;
select * from projects;
set SQL_SAFE_UPDATES = 0;
-- 1. Assign unassigned projects to a default person (Eg. Frank )
update projects set assignedto = 'Joseph' where assignedto is null;

-- 2. Update start date to today for projects that haven't started
update projects set start = curdate() where start is null;

-- 3. update the project name of all completed projects to "completed" instead of the existing name.
update projects set name = 'completed' where end is not null;

select * from projects;

# Task:
# Delete operation:
-- 1. Delete unassigned projects
delete from projects where assignedto is null;
-- 2. Delete projects that have not started yet
delete from projects where start is null;
-- 3. Delete proejcts that have been already completed
delete from projects where name = 'completed';
select * from projects;

# ------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Orders (
 id INT,
 customer_name VARCHAR(100),
 order_date DATE,
 total_amount DECIMAL(10,2)
 );
 desc orders;
 
 INSERT INTO Orders VALUES
 (1, 'Alice', '2024-03-01', 1500.00),
 (2, 'Bob', '2024-03-05', 450.00),
 (3, 'Charlie', '2024-03-10', 2500.00),
 (4, 'Diana', '2024-03-15', 800.00),
 (5, 'Eve', '2024-03-20', 1200.00),
 (6, 'Frank', '2024-03-25', 3000.00),
 (7, 'Grace', '2024-04-02', 1800.00),
 (8, 'Henry', '2024-04-08', 950.00),
 (9, 'Ivy', '2024-04-12', 2750.00),
 (10, 'Jack', '2024-04-18', 650.00),
 (11, 'Kevin', '2024-04-22', 4200.00),
 (12, 'Lily', '2024-05-01', 1350.00),
 (13, 'Michael', '2024-05-08', 5000.00),
 (14, 'Nancy', '2024-05-15', 2250.00),
 (15, 'Oliver', '2024-05-25', 900.00);
 
 select * from orders;
 
 # Queries Task:
 # Doing select, update, and delete operations with orders table.
 
 -- 1. Select order details in between "2024-3-3" to "2024-3-10"
 select * from orders where order_date between "2024-3-3" and "2024-3-10";
 
 -- 2. display orders palced between "2024-04-01" to "2024-04-30"
 select * from orders where order_date between "2024-04-01" and "2024-04-30";
 
 -- 3. display orders whose total amount is between 500 and 1500
 select * from orders where total_amount between 500 and 1500;
 
 -- 4. Increase the price of the products ordered in between "2024-03-04" to "2024-03-10" with 1000.
 # select *, total_amount+1000 as updated_total_amount from orders where order_date between "2024-03-04" and "2024-03-10";
 select * from orders;
 update orders set total_amount = total_amount + 1000 where order_date between "2024-03-04" and "2024-03-10";
 
 -- 5. Reduce the total amount by 200 for orders between 1000 and 2000.
 select *, total_amount - 200 as updated_total_amount from orders where total_amount between 1000 and 2000;
 update orders set total_amount = total_amount - 5 where total_amount between 1000 and 2000;
 
 -- 6. Increase the total amount by 10% for orders between 2500 and 5000.
 select *, total_amount + (total_amount * 0.1) as gst_amount from orders where total_amount between 2500 and 5000;
 update orders set total_amount = total_amount + (total_amount * 0.1) where total_amount between 2500 and 5000;
 
 -- 7. Remove products from orders placed in between "2024-03-10" to "2024-03-20"
 delete from orders where order_date between "2024-03-10" and "2024-03-20";

-- 8. Delete orders whose total amount is between 2500 and 5000.
delete from orders where total_amount between 2500 and 5000;

select * from orders;