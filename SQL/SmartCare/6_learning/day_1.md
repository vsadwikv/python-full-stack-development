
# Day 01 – SQL Learning | Database Fundamentals and DDL

**Date:** 16 December 2026
**Project:** SmartCare – Clinic & Lab Management System
**Database:** `smartcare_db`
**Day:** 1/150

---

## 1. Storage Areas

Storage areas are locations where data is stored temporarily or permanently.

There are two main types:

### 1.1 Temporary Storage Areas

Temporary storage areas hold data for a short period. The data may disappear when the application or system is closed, restarted or the temporary storage is cleared.

**Examples:**

- RAM (Random Access Memory)
- Cache memory
- Temporary files

**Characteristics:**

- Used for temporary data storage.
- Usually faster to access.
- Data may be lost when power is switched off.
- Useful while applications and programs are running.

### 1.2 Persistent Storage Areas

Persistent storage areas store data for a long period, even when the system is switched off.

**Examples:**

- HDD (Hard Disk Drive)
- SSD (Solid State Drive)
- USB drives
- Memory cards

**Characteristics:**

- Stores data for long-term use.
- Data remains available after restarting the computer.
- Used for storing files, applications and databases.
- Generally provides larger storage capacity than RAM.

---

## 2. FMS vs DBMS

### What is FMS?

FMS stands for File Management System. It is a system in which data is stored and managed using separate files.

### What is DBMS?

DBMS stands for Database Management System. It is software used to create, store, organise, retrieve and manage data in databases.

### Seven differences between FMS and DBMS

| No. | FMS                                                         | DBMS                                                     |
| --- | ----------------------------------------------------------- | -------------------------------------------------------- |
| 1   | Stores data in separate files.                              | Stores data in an organised database.                    |
| 2   | Data redundancy can be high.                                | Helps reduce data redundancy.                            |
| 3   | Data consistency is difficult to maintain.                  | Provides better data consistency.                        |
| 4   | Data sharing is comparatively difficult.                    | Supports easier data sharing among users.                |
| 5   | Security features are generally limited.                    | Provides database security and access control features.  |
| 6   | Data retrieval may require separate programs.               | Provides query languages such as SQL for data retrieval. |
| 7   | Backup and recovery are generally more difficult to manage. | Provides backup and recovery mechanisms.                 |

---

## 3. Basic Database Terminology

### 3.1 What is Data?

Data refers to raw facts and figures that can be processed to produce meaningful information.

**Example:**

- Patient name: Ravi
- Age: 25
- Phone number: 9876543210

These individual values are examples of data.

### 3.2 What is a Field?

A field is a single category or attribute used to store a particular type of information in a table.

**Example:**

| patient_id | first_name | gender |
| ---------- | ---------- | ------ |
| P101       | Ravi       | Male   |

Here, `patient_id`, `first_name` and `gender` are fields (columns).

### 3.3 What is a Record?

A record is a complete collection of related field values representing one particular entry in a table.

**Example:**

| patient_id | first_name | gender |
| ---------- | ---------- | ------ |
| P101       | Ravi       | Male   |

The entire row represents one patient record.

### 3.4 What is a Database?

A database is an organised collection of related data that can be stored, accessed, managed and updated.

**Example:** SmartCare database contains information about patients, doctors, clinics, diagnostic centres and appointments.

---

## 4. Data vs Database vs DBMS

| No. | Data                     | Database                              | DBMS                                |
| --- | ------------------------ | ------------------------------------- | ----------------------------------- |
| 1   | Raw facts and figures.   | Organised collection of related data. | Software used to manage databases.  |
| 2   | Individual values.       | Collection of related records.        | Manages the stored records.         |
| 3   | Can exist independently. | Requires a storage system.            | Provides tools to manage databases. |
| 4   | Example: Ravi, 25.       | Example: SmartCare database.          | Example: MySQL.                     |

**Simple understanding:**

- Data = Individual facts.
- Database = Organised collection of data.
- DBMS = Software that manages the database.

---

## 5. Relationship Between DBMS and RDBMS

### What is RDBMS?

RDBMS stands for Relational Database Management System.

It is a type of DBMS that organises data into tables consisting of rows and columns and supports relationships between tables.

**Relationship:**

RDBMS is a type of DBMS.

All RDBMSs are DBMSs, but not all DBMSs are relational database management systems.

**Examples:**

- DBMS: Database management systems in general.
- RDBMS: MySQL, PostgreSQL, Oracle Database and Microsoft SQL Server.

---

## 6. Client-Server Architecture

Client-server architecture is a computing model in which a client sends requests to a server, and the server processes those requests and sends responses.

It has three main components.

### 6.1 Client

A client is an application or device that sends requests to a server to access services or information.

**Examples:**

- Web browser
- Desktop application
- Mobile application

### 6.2 Server

A server is a computer or software system that receives client requests, processes them and provides responses.

**Examples:**

- Web server
- Application server
- Database server

### 6.3 Protocol

A protocol is a set of rules that defines how communication happens between clients and servers.

**Examples:**

- HTTP – Hypertext Transfer Protocol
- HTTPS – Hypertext Transfer Protocol Secure
- TCP/IP – Communication protocols used for network communication.

### Simple client-server workflow

1. Client sends a request.
2. Server receives the request.
3. Server processes the request.
4. Server sends a response.
5. Client displays the result.

**Example:** When a user searches for a patient in a clinic application, the application sends a request to the server. The server retrieves the authorised patient information from the database and returns the result.

---

## 7. SQL – Structured Query Language

SQL stands for Structured Query Language.

It is a language used to communicate with relational databases to create, manage, manipulate and retrieve data.

### 7.1 Categories of SQL Commands

SQL commands are commonly grouped into five categories.

| Category | Full Form                    | Basic Purpose                             |
| -------- | ---------------------------- | ----------------------------------------- |
| DDL      | Data Definition Language     | Defines and modifies database structures. |
| DML      | Data Manipulation Language   | Inserts, updates and deletes records.     |
| DQL      | Data Query Language          | Retrieves data from databases.            |
| DCL      | Data Control Language        | Controls database access and permissions. |
| TCL      | Transaction Control Language | Manages database transactions.            |

### 7.2 DDL – Data Definition Language

DDL is used to create, modify and delete database objects such as databases and tables.

**DDL commands covered:**

1. CREATE
2. ALTER
3. DROP
4. TRUNCATE

### CREATE

The CREATE command is used to create database objects such as databases and tables.

**Syntax – Create Database:**

```sql
CREATE DATABASE database_name;
```

**Example:**

```sql
CREATE DATABASE smartcare_db;
```

**Syntax – Create Table:**

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype
);
```

**Example:**

```sql
CREATE TABLE patients (
    patient_id VARCHAR(30),
    first_name VARCHAR(50),
    phone_number VARCHAR(18)
);
```

### ALTER

The ALTER command is used to modify the structure of an existing table.

**1. ALTER ADD**

Used to add a new column to an existing table.

Syntax:

```sql
ALTER TABLE table_name
ADD column_name datatype;
```

Example:

```sql
ALTER TABLE patients
ADD email VARCHAR(100);
```

**2. ALTER RENAME**

Used to rename an existing table or column, depending on the syntax supported by the database.

Rename a table in MySQL:

```sql
ALTER TABLE old_table_name
RENAME TO new_table_name;
```

Example:

```sql
ALTER TABLE patients
RENAME TO patient_details;
```

Rename a column in MySQL:

```sql
ALTER TABLE table_name
RENAME COLUMN old_column_name TO new_column_name;
```

Example:

```sql
ALTER TABLE patient_details
RENAME COLUMN first_name TO patient_name;
```

**3. ALTER MODIFY**

Used to change the data type or definition of an existing column in MySQL.

Syntax:

```sql
ALTER TABLE table_name
MODIFY column_name new_datatype;
```

Example:

```sql
ALTER TABLE patient_details
MODIFY patient_name VARCHAR(100);
```

**4. ALTER DROP**

Used to remove an existing column from a table.

Syntax:

```sql
ALTER TABLE table_name
DROP COLUMN column_name;
```

Example:

```sql
ALTER TABLE patient_details
DROP COLUMN email;
```

### DROP

The DROP command is used to permanently remove a database object, such as a table or database.

**Syntax – Drop Table:**

```sql
DROP TABLE table_name;
```

Example:

```sql
DROP TABLE patient_details;
```

**Syntax – Drop Database:**

```sql
DROP DATABASE database_name;
```

Example:

```sql
DROP DATABASE smartcare_db;
```

### TRUNCATE

The TRUNCATE command removes all records from a table while keeping the table structure.

Syntax:

```sql
TRUNCATE TABLE table_name;
```

Example:

```sql
TRUNCATE TABLE patients;
```

**Important difference:**

- DROP removes the table structure and its data.
- TRUNCATE removes all records but retains the table structure.
- ALTER modifies the existing table structure.
- CREATE creates a new database object.

---

## 8. SQL Data Types Covered

| Data Type  | Purpose                         | Example           |
| ---------- | ------------------------------- | ----------------- |
| VARCHAR(n) | Variable-length character data. | Patient name      |
| CHAR(n)    | Fixed-length character data.    | Fixed-length code |
| INT        | Whole numbers.                  | Experience years  |
| DATE       | Date values.                    | Registration date |
| TIME       | Time values.                    | Appointment time  |
| TEXT       | Longer text values.             | Reason for visit  |

---

## 9. Practical Implementation – SmartCare

**Database created:** `smartcare_db`

**Tables created:**

1. `patient_registration`
2. `doctor_details`
3. `clinics`
4. `diagnostic_centres`
5. `appointments`

**Practical work completed:**

- Created the SmartCare database.
- Selected the database schema.
- Created five initial tables.
- Defined columns and selected suitable data types.
- Organised the SQL project files.

---

## 10. Key Learnings

- Understood temporary and persistent storage.
- Learned the difference between FMS and DBMS.
- Understood data, fields, records and databases.
- Learned the relationship between DBMS and RDBMS.
- Understood client-server architecture and its components.
- Learned the five categories of SQL commands.
- Studied DDL commands and their syntax.
- Practised creating and modifying database tables.

## 11. Next Learning Goals

- Learn DML commands.
- Practise inserting records into SmartCare.
- Understand how to update and delete records.
- Continue developing the database through practical exercises.

---

**Day 1 Status:** Completed

**Project Progress:** SmartCare database foundation and initial table creation completed.
