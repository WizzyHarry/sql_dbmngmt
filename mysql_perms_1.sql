use mysql;

drop database if exists krf21;
create database if not exists krf21;

use krf21;

SHOW TABLES LIKE 'company';
SHOW TABLES LIKE 'customer';

-- Create users on localhost
CREATE USER 'user1'@'localhost' IDENTIFIED BY 'pass4user1';
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'pass4user2';

-- user1: can read and modify (update/delete) but NOT insert
GRANT SELECT, UPDATE, DELETE ON krf21.company  TO 'user1'@'localhost';
GRANT SELECT, UPDATE, DELETE ON krf21.customer TO 'user1'@'localhost';

-- user2: can read and insert into customer only
GRANT SELECT, INSERT ON krf21.customer TO 'user2'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'user1'@'localhost';
SHOW GRANTS FOR 'user2'@'localhost';

-- Switch users in MySQL workbench using the host login screen
-- or in terminal using the following commands:
-- user1:  mysql -u user1 -p
-- user2:  mysql -u user2 -p


-- For User1 (in user1 session):
-- =====================================
-- Transaction & Rollback are used to ensure no data is permanently changed.
-- This is a demonstration of permissions, not actual data manipulation.

SHOW GRANTS;
use krf21;

-- Will execute
SELECT * FROM company;
SELECT * FROM customer;

-- Insert into company (will FAIL with permission error)
START TRANSACTION;
INSERT INTO company
VALUES
(null,'C-Corp','205 Blue Rd','Miami','FL','165745362','1273848302','340000.00','wall@co.com','wall.co',null);
ROLLBACK;

-- Insert into customer (will FAIL with permission error)
START TRANSACTION;
INSERT INTO customer
VALUES
(null,2,unhex(SHA2(CONCAT(@salt, 000456734),512)),@salt,'Discount','Denny','Hemming','672 Drop City','Miami','FL','742345678','2389793294','dennis@gmail.com','4000.00','55000.00',null);
ROLLBACK;


-- For User2 (in user2 session):
-- =====================================
-- Transaction & Rollback are used to ensure no data is permanently changed.
-- This is a demonstration of permissions, not actual data manipulation.

SHOW GRANTS;
use krf21;
SELECT CURRENT_USER() AS who_am_i, VERSION() AS mysql_version;

-- Select from company (will FAIL with permission error)
SELECT * FROM company;

-- Will execute
SELECT * FROM customer;

-- Insert into company (will FAIL with permission error)
START TRANSACTION;
INSERT INTO company
VALUES
(null,'C-Corp','205 Blue Rd','Miami','FL','165745362','1273848302','340000.00','wall@co.com','wall.co',null);
ROLLBACK;

-- Will execute
START TRANSACTION;
set @salt=RANDOM_BYTES(64);
INSERT INTO customer
VALUES
(null,2,unhex(SHA2(CONCAT(@salt, 000556789),512)),@salt,'Discount','Denny','Hemming','672 Drop City','Miami','FL','742345678','2389793294','dennis@gmail.com','4000.00','55000.00',null);
ROLLBACK;
