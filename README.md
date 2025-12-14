# SQL | DB-Management | Entity Relationships

**Keith Faunce**

This portfolio showcases my hands-on experience with **relational database design and management**, using systems such as **MySQL, SQLite, T-SQL, and Oracle SQL**. The projects highlight key database concepts including **DDL/DML operations, entity relationship modeling, encryption, hashing, user permissions, and advanced SQL querying**

<br>

## Snowflake SQL DDL & DML statements + ERD

<b>Entity relationship diagram designed using Draw.io Workbench based on business criteria.
After normalizing the database, and ensuring appropriate entity relationships, the diagram was reverse engineered for table CREATE statements. An LLM generated applicable synthetic data to be use for querying.</b>

* Create & Insert SQL: [Data Population](snowsql1_CI.sql)

* Basic & Advanced Querying: [Querying](snowsql1_Query.sql)

#### ERD Visual (MySQL-Workbench)

![ERD_p1](snowflakeERD1.png)

<br>

## MySQL Salting & Hashing + DBA Permissions

<b>This simple relational database hides the social security numbers of customers, even if the number is not unique.</b>

<p>In this case, setting my salt value as MySQL's random_bytes() function, mixing the salt with the original value. 
This prevents attackers from using rainbow tables to reverse engineer the data.</p>

* Simple relational DB with salting & hashing: [Salt & Hash](mysql_hash_1.sql)

#### Visual

![Salty](salty.PNG)

### Grant Permissions

<b>Using the same relational DB, I created two new users (user1, user2), granting each specific permissions, and demonstrating if the queries would execute or not.</b>

_The file showcases these permissions_

* User permissions within a database: [User Permissions](mysql_perms_1.sql)

<br>

## Oracle SQL

<p>Following business rules, I designed a simple relational database using Oracle's DBMS.
The following files contain CREATE & INSERT statements, along with a multitude of SQL queries for the database.</p>

* Create & Insert statements using Oracle SQL: [Oracle Create/Insert](oracle_CI_p1.sql)

* Oracle SQL queries for the DB: [Oracle Queries](oracle_dml_p1.sql)

## Large MySQL Relational DB with Encryption + Queries

<p>Using the business rules criteria, I created a relational database with encryption utilizing MySQL-Workbench.
This project includes more complex queries, including stored procedures and triggers.
Along with an entity relationship diagram.</p>

* Create & Insert statements: [Table Creation & Insertion](mysql_CI_p2.sql)

* SQL queries with triggers & procedures: [MySQL Queries](mysql_dmlq_p2.sql)

#### ERD Visual (MySQL-Workbench)

![ERD2](erd2.png)
