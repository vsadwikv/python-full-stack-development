show databases;
use fps_10;

create table employees (
	emp_id varchar(30),
    emp_name varchar(100) not null,
    salary decimal(10, 2)
);
insert into employees (emp_id, salary) values ('A261012', '', 50000);

desc employees;
insert into employees(emp_id, emp_name, salary) values ('A261012', 'Virat Mehra', 50000);
alter table employees add email varchar(50) not null;
select * from employees;
desc employees;
SET SQL_SAFE_UPDATES = 0;
update employees set email = 'virat13@gmail.com' where emp_id = 'A261012';
insert into employees values ('A261022', 'virat mishra', 650000, 'virat13@gmail.com');
update employees set emp_name = 'Virat Mishra' where emp_id = 'A261022';

# Customer table creation for unqiue values

create table customer (
	c_id varchar(30) not null unique,
    c_name varchar(100) not null,
    c_address tinytext
);
desc customer;
insert into customer values ('B261230', 'Rahul choudhary', '11-2-222, beside dmart, madhapur, hdyerabad, 500081');
select * from customer;

-- default constraint
drop table if exists products ;
create table products (
	p_id varchar(30) primary key,
    emp_id varchar(30) not null unique,
    p_name varchar(60),
    P_built_date date, -- YYYY-MM-DD
    p_country varchar(40) default 'INDIA'
);
desc products;
select * from products;

insert into products (p_id, emp_id, p_name, p_built_date) values ('A271032', 'A261012', 'dish-washer', '2026-12-24');

# orders table creation for composite key constraint

create table orders (
	o_id varchar(30) not null unique,
	p_id varchar(30) not null,
    c_id varchar(30) not null,
    p_name varchar(60) not null,
    p_code varchar(80) unique,
    primary key (o_id, p_id, c_id)
);

desc orders;

# Check Constraint

create table sales (
	sale_id int primary key,
    p_id varchar (30) not null,
    c_id varchar (30) not null,
    paymentStatus varchar(30) check (paymentStatus IN ('Paid', 'Pending', 'Failed'))
);

insert into sales values (10223, 'A271032', 'B261230', 'Paid');
select * from sales;
# foreign key:

create database pfs_10;
use pfs_10;

-- parent table

create table departments (
	dept_id int primary key,
    dept_name varchar(50)
);


-- child table

create table employees (
	emp_id int primary key,
    emp_name varchar(50),
    dept_id int,
    foreign key (dept_id) references departments (dept_id)
);

insert into departments values (1102, 'IT');
insert into departments values (1023, 'HR');
insert into departments values (1112, 'Finance');
insert into departments values (1232, 'Sales');
insert into departments values (1001, 'Non-IT');
insert into employees values (2013, 'Sony Christain', 1102);
insert into employees values (2011, 'Robert Andrio', 1001);
insert into employees values (2131, 'Kyra Cindre', 1112);
insert into employees values (2019, 'Joseph', 1232);
select * from departments;
select * from employees;

# Delete from departments where dept_id = 1102
# Delete from departments where dept_id = 1112


