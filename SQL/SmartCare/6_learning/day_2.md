# Day 02 – SQL Learning | SQL Commands: DDL Commands

**Date:** 17 December 2026
**Project:** SmartCare – Clinic & Lab Management System
**Database:** `smartcare_db`
**Day:** 2/150

### 1. SQL Commands:

##### DDL:

Defines the structure of database objects like (tables, databases, schemas, indexes, etc)

- CREATE
- ALTER
- DROP
- TRUNCATE
- RENAME
- COMMENT

a. CREATE: creates a new  database, tables, schemas, triggers, stored procedures, etc.

```SQL
CREATE DATABASE DATABASE_NAME;

CREATE TABLE TABLE_NAME (
  column_name datatype(size) constraint,
  column_name datatype(size) constraint,
  .......................................
  .......................................
  nth_column_name datatype(size) constraint
  );
```

b. ALTER: modify the structure of the existing table.

- ALTER ADD:

```SQL
ALTER TABLE EXISTING_TABLE_NAME 
ADD NEW_COLUMN_NAME NEW_DATATYPE(NEW_SIZE) NEW_CONSTRAINT;
```

- ALTER MODIFY:

```SQL
ALTER TABLE EXISTING_TABLE_NAME
MODIFY COLUMN_NAME NEW_DATATYPE(NEW_SIZE) NEW_CONSTRAINT;
```

- ALTER RENAME:

```SQL
ALTER TABLE EXISTING_TABLE_NAME RENAME COLUMN EXISTING_COLUMN_NAME TO NEW_COLUMN_NAME;
```

- ALTER CHANGE:

```SQL
ALTER TABLE EXISTING_TABLE_NAME CHANGE EXISTING_COLUMN_NAME TO NEW_COLUMN_NAME NEW_DATATYPE(NEW_SIZE) NEW_CONSTRAINT;
```

- ALTER DROP:

```SQL
ALTER TABLE EXISTING_TABLE_NAME DROP COLUMN EXISTING_COLUMN_NAME;
```

c. DROP:

```SQL
DROP TABLE EXISTING_TABLE_NAME;
```

d. TRUNCATE:

```SQL
TRUNCATE TABLE EXISTING_TABLE_NAME;
```

e. COMMENT:

- for a table:

```SQL
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50)
) COMMENT = 'Employee details table';
```

- for a column:

```SQL
CREATE TABLE employees (
    emp_id INT COMMENT 'Unique employee ID',
    emp_name VARCHAR(50) COMMENT 'Employee name'
);
```

- to modify an existing comment:

```SQL
ALTER TABLE employees
COMMENT = 'Updated employee details';

ALTER TABLE employees
MODIFY emp_name VARCHAR(50)
COMMENT 'Updated employee name';
```

- to remove a comment:

```SQL
ALTER TABLE employees
COMMENT = '';

ALTER TABLE employees
MODIFY emp_name VARCHAR(50)
COMMENT '';

COMMENT ON TABLE employees IS '';
```

### 2. Practical Learnings:

* Studied DDL commands and their purpose.
* Practised different ALTER TABLE operations.
* Explored database and table modifications.
* Created a small database experiment independently using the MySQL client terminal.

### 3. Key Learning Outcome:

Understood how DDL commands are used to create, modify, rename and remove database structures and how comments can document database objects.

### 4. Next Learning Goals

* Review Day 1 and Day 2 SQL concepts.
* Practise DDL commands independently.
* Continue learning the next SQL command categories.
* Apply the concepts through the SmartCare project.
