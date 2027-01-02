# Operators

show databases;
drop database pfs_10;
create database pfs_10;
use pfs_10;

CREATE TABLE Products (
 id INT,
 name VARCHAR(100),
 price DECIMAL(10,2),
 qty INT
 );
 
 INSERT INTO Products VALUES
 (1, 'Pen', 10.00, 100),
 (2, 'Notebook', 25.00, 50),
 (3, 'Pencil', 5.00, 200),
 (4, 'Eraser', 3.00, 300),
 (5, 'Marker', 15.00, 80),
 (6, 'Scale', 20.00, 150),
 (7, 'Sharpener', 8.00, 120),
 (8, 'Geometry Box', 120.00, 40),
 (9, 'Sketch Pen', 60.00, 75),
 (10, 'Crayons', 90.00, 55);
 
 desc products;
 select * from products;
 
 -- 1. Calculate total values of each product adding tax of 12 percent.
 select id, name, price , price + (price * 0.12) as tax, qty from products;
 
 -- 2. Calculate discounted price by subtracting price with 5 rs.
 select id, name, price, price - (price - 5) as discount, qty from products; 
 select id, name,price, price - 5 as discount_price, qty from products;
 
 -- 3. Total inventory value for each product.
 select id, name, price, qty, price * qty as total_qty_price from products;
 
 -- 4. Calculate price per 10 units
 select id, name, price, qty, (price * qty)/10 as units_10 from products;
 
 -- 5. Find products where quantity is not a multiple of 50
 select id, name, price, qty, qty % 50 != 0 as not_50_divisible from products;
 select id, name, price, qty from products where qty % 50 != 0;
 
 # task
 # Updation and deletion
 select * from products;
 -- 1. Add 2 units to all products
 set SQL_SAFE_UPDATES = 0;
 update products set qty = qty + 2;
 
 -- 2. Reduce the price of every product by 5 rupees.
 
 update products set price = price - 5;
 
 -- 3. Double the quantity of erasers.
 
 update products set qty = qty * 2 where name = 'Eraser';
 
 -- 4. Reduce the quantity of markers to half.
 
 update products set qty = qty / 2 where name = 'Marker';
 
 -- 5. Delete products where quanitty is less then 100.
 
 delete from products where qty < 100;
 
 select * from products;

# Relational Operators or Comparison Operators

CREATE TABLE StudentScores (
 id INT,
 name VARCHAR(100),
 subject VARCHAR(50),
 marks INT
 );
 
 INSERT INTO StudentScores VALUES
 (1, 'Alice', 'Math', 95),
 (2, 'Bob', 'Math', 76),
 (3, 'Charlie', 'Math', 59),
 (4, 'Diana', 'Math', 88),
 (5, 'Eve', 'Math', 40),
 (6, 'Frank', 'Math', 95),
 (7, 'Grace', 'Science', 67),
 (8, 'Henry', 'Science', 82),
 (9, 'Ivy', 'English', 91),
 (10, 'Jack', 'English', 55),
 (11, 'Kevin', 'Math', 73),
 (12, 'Lily', 'Science', 48),
 (13, 'Mia', 'English', 100),
 (14, 'Noah', 'Math', 64),
 (15, 'Olivia', 'Science', 79);
 
 select * from StudentScores;
 
 # Task:
 
 -- 1. Display students who scored more then 80.
 select * from StudentScores where marks > 80;
 
 -- 2. Display students who score 60 or more.
 select * from StudentScores where marks >= 60;
 
 -- 3. Display students who scored less then 50.
 select * from StudentScores where marks < 50;
 
 -- 4. Display students who scored marks exactly 95.
 select * from StudentScores where marks = 95;
 
 -- 5. Display students who did not score marks 95.
 select * from StudentScores where marks != 95;
 
 -- 6. Display students who scored 60 or less.
 select * from StudentScores where marks <= 60;
 
 # Task:
 # updation queries 

 -- 1. Increase marks by 10 for students who scores less then 50.
 update StudentScores set marks = marks + 10 where marks < 50;
 
 -- 2. Boost students with marks 60 or below by 5 marks
 update StudentScores set marks = marks + 5 where marks <= 60;
 
 -- 3. Add 2 bonus marks for students who scored more than 90.
 update StudentScores set marks = marks + 2 where marks > 90;
 
 -- 4. Award 3 extra marks to students scoring 80 or more.
 update StudentScores set marks = marks + 3 where marks >= 80;
 
 -- 5. Reduce 1 mark from students who did not score exactly 95.
 update StudentScores set marks = marks - 1 where marks != 95;
 
 -- 6. Set full marks (100) for students who scored exactly 95 (e.g., bonux policy)
 update StudentScores set marks = 100 where marks = 95;
 
 select * from StudentScores;
 
 # Task:
 # Deletion:
 
 -- 1. Delete students who scored below 50 (assume they failed)
 delete from StudentScores where marks < 50;
 
 -- 2. Delete students who scored 60 or below
 delete from StudentScores where marks <= 60;
 
 -- 3. Delete students who scored above 90 (testing or cleanup)
 delete from StudentScores where marks > 90;
 
 -- 4. Delete students who scored 80 or more
 delete from StudentScores where marks >= 80;
 
 -- 5. Delete students whose marks are not equal to 95 (keep only top Scores)
 delete from StudentScores where marks != 95;
 
 -- 6. Delete students who scored exactly 76
 delete from StudentScores where marks = 76;
 
 select * from StudentScores;
 
 # Logical Operators:
 
 CREATE TABLE Employees (
   id INT,
   name VARCHAR(100),
   department VARCHAR(100),
   salary INT,
   isactive BOOLEAN
);

Insert Into employees values
(1, 'Rahul Sharma', 'IT', 50000, TRUE),
(2, 'Priya Reddy', 'HR', 30000, TRUE),
(3, 'Amit Kumar', 'Finance', 45000, FALSE),
(4, 'Sneha Patel', 'IT', 35000, TRUE),
(5, 'Vikram Singh', 'Finance', 28000, TRUE),
(6, 'Anjali Mehta', 'HR', 32000, FALSE),
(7, 'Kiran Rao', 'IT', 60000, TRUE),
(8, 'Pooja Verma', 'Marketing', 27000, TRUE);
desc Employees;
select*from employees;

# Task: 
# Select queries:

-- 1. Display IT department employees whose salary is greater than 40000.
select * from employees where department = 'it' and salary > 40000;

-- 2. Display employees who belong to the HR department or whose salary is less than 35000.
select * from employees where department = 'HR' or salary < 35000;

-- 3. Display employees who are not in the HR department.
select * from employees where department != 'hr';
select * from employees where not department = 'hr';
select * from employees where department <> 'hr';

-- 4. Display employees whose department is Finance or whose salary is greater than 30000 and are active.
select * from employees where (department = 'finance' or salary > 30000) and isactive;
select * from employees where (department = 'finance' or salary > 30000) and isactive = 1;

-- 4. Display employees whose department is Finance or whose salary is greater than 30000 and are not active.
select * from employees where (department = 'finance' or salary > 30000) and not isactive;
select * from employees where (department = 'finance' or salary > 30000) and isactive != 1;

# Task:
# Updations:
select * from employees;
-- 1. Increase salary by 2000 for active IT employees earning less than 60000.
update employees set salary = salary + 2000 where department = 'IT' and salary < 60000 and isactive;

-- 2. Reduce salary by 10% for finance department employees or inactive employees.
update employees set salary = salary - (salary * 0.1) where (department = 'finance') or (not isactive);

-- 3. make all non-IT employees inactive.
update employees set isactive = False where not department = 'IT';

# Task:
# Deletions:

-- 1. delete employees from the hr department who are also inactive.
delete from employees where department = 'hr' and not isactive;

-- 2. delete employees who are either from finance or have a salary less than 35000
delete from employees where department = 'finance' or salary < 35000;

-- 3. delete all employees not in the IT department
delete from employees where not department = 'IT';

select * from employees;
