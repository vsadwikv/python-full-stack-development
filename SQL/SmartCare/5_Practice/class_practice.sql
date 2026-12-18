-- Day 1 and Day 2 practice

/*
DDL Commands
	a. CREATE
	b. ALTER
		i. ALTER ADD
        ii. ALTER MODIFY
        iii. ALTER RENAME
        iv. ATLER DROP
    c. DROP
    d. TRUNCATE
    e. RENAME
    f. COMMENT
*/

SHOW DATABASES;
CREATE DATABASE fps_10;
USE fps_10;
CREATE TABLE students(
	stud_id varchar(20),
    first_name varchar(60),
    last_name varchar(30),
    age tinyint,
    date_of_birth date,
    phone varchar(18),
    email varchar(80),
    address tinytext,
    branch varchar(50),
    date_of_admission date
);

DESC students;
SHOW COLUMNS FROM students;

ALTER TABLE students
ADD fees DECIMAL(10,2);

ALTER TABLE students
ADD location tinytext AFTER address;

ALTER TABLE students DROP COLUMN stud_id;

ALTER TABLE students
ADD stud_id varchar(30) FIRST;

ALTER TABLE students DROP COLUMN addmission_number;

ALTER TABLE students CHANGE branch department varchar(60);

ALTER TABLE students RENAME COLUMN location to city;

ALTER TABLE students modify COLUMN first_name varchar(70);

ALTER TABLE students RENAME students_records;
DESC students_records;

-- Task:
/*
SQL Practical – Create Table

Question:

Create a table named company_staff.

Add the following columns:
emp_id, age, experience, gender, emp_name, address,
salary, department, skills, joining_date.

Use the following data types:

1. emp_id       - INT
2. age          - TINYINT
3. experience   - SMALLINT
4. gender       - CHAR(1)
5. emp_name     - VARCHAR(50)
6. address      - TINYTEXT
7. salary       - DECIMAL(10,2)
8. department   - ENUM('HR', 'IT', 'Sales', 'Finance', 'Support')
9. skills       - SET('Java', 'Python', 'SQL', 'Excel', 'Communication')
10. joining_date - DATE

Additional Instructions:

1. Make emp_id the PRIMARY KEY.
2. Display the structure of the table after creation.
3. Show all tables available in the database.
*/

CREATE TABLE company_staff (
	emp_id int,
    age tinyint,
    experience smallint,
    gender char(1),
    emp_name varchar(50),
    address tinytext,
    salary decimal(10, 2),
    department enum('HR', 'IT', 'Sales', 'Finance', 'Support'),
    skills set('Java', 'Python', 'SQL', 'Excel', 'Communication'),
    joining_date date
);

ALTER TABLE company_staff MODIFY COLUMN emp_id int primary key;

DESC company_staff;

SHOW tables;

DESC students_records;

ALTER TABLE students_records RENAME students;

DESC students;

ALTER TABLE students DROP city;

CREATE TABLE employees (
	emp_id varchar(20),
    emp_name varchar(50),
    age tinyint,
    phone varchar(18),
    email varchar(40),
    address tinytext,
    city tinytext,
    department enum('IT', 'HR', 'Sales', 'Finance'),
    skills set(''),
    salary decimal(10,2)
);

DESC employees;

DROP TABLE employees;

RENAME TABLE employees TO codegnan_students;

DESC codegnan_students;

ALTER TABLE codegnan_students MODIFY COLUMN emp_name varchar(100) COMMENT "Modified the datatype of the employee name.";

/*
day_3:
DML Commands:
INSERT
UPDATE
DELETE
*/

DESC codegnan_students;

INSERT INTO codegnan_students (emp_id, emp_name, age, phone, email, address, department, salary) VALUES (
		'10A12', 'Rahul Singh', 27, '+91 9843754545', 'rahul17@gmail.com', '12-3-4, ag-12, madhapur hyderabad - 500081', 'HR', 150000
);

SELECT * FROM codegnan_students;

INSERT INTO codegnan_students (emp_id, emp_name, age, phone, email, address, department, salary) VALUES
		('10A12', 'Rahul Singh', 27, '+91 9843754545', 'rahul17@gmail.com', '12-3-4, ag-12, madhapur hyderabad - 500081', 'HR', 150000),
        ('1AB24', 'Mansi Choudhary', 25, '+91 8993287438', 'mansich23@gmail.com', '03-22-1, mg-11, miyapur hyderabad - 50083', 'IT', 300000);

ALTER TABLE codegnan_students RENAME employees;

SELECT * FROM employees;
DESC employees;

ALTER TABLE employees MODIFY COLUMN skills set('Excel-spreadsheet', 'java', 'python', 'powerbi', 'Data Analytics', 'SQL');
INSERT INTO employees
VALUES
	('1BA32', 'Yash Rajput', 30, '+91 8399249282', 'yashrj23@gmail.com', '23-1-32, hg-32, jublee hils check-post hyderabad 530082', 'jublee hills', 'Sales','powerbi', 120000);

INSERT INTO employees
VALUES
('1BA32', 'Yash Rajput', 30, '+91 8399249282', 'yashrj23@gmail.com', '23-1-32, hg-32, jublee hils check-post hyderabad 530082', 'jublee hills', 'Sales','powerbi', 120000);

 -- UPDATE Command:
 SET SQL_SAFE_UPDATES = 0;
 -- UPDATE TABLE_NAME SET COLUMN_NAME = VALUE WHERE CONDITION;
 
 UPDATE employees SET age = 23 WHERE emp_id = '10A12';
 
 SELECT * FROM employees;
 
 SELECT * FROM employees
 WHERE emp_id = '10A12';
 
 -- Task: Update the emp_name of an employees with name Raj Sinha by with the person name Rahul Singh.
 UPDATE employees SET emp_name = 'Raj Sinha' WHERE emp_name = 'Rahul Singh';
 SELECT * FROM employees
 WHERE emp_id = '10A12';
/* 
 Task: 
	i. Change the department to finance whose age is 30,
    ii. Chaneg emp_id to '1CA22' whose emp_name is Raj Sinha,
    iii. assign the city name as LB Nagar whose emp_id is '1CA22'
*/

UPDATE employees SET department = 'Finance' WHERE age = 30;
UPDATE employees SET emp_id = '1CA22' WHERE emp_name = 'Raj Sinha';
UPDATE employees SET city = 'LB Nagar' WHERE emp_id = '1CA22';

-- DELETE Command
-- SYNTAX: DELETE FROM TABLE_NAME WHERE COMDITION;
SELECT * FROM employees;
DELETE FROM employees WHERE age > 26;
DELETE FROM employees;
TRUNCATE TABLE employees;