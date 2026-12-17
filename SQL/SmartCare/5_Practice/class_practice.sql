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