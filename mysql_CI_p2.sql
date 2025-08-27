DROP SCHEMA IF EXISTS krf21;
CREATE SCHEMA IF NOT EXISTS krf21;
SHOW WARNINGS;
USE krf21;

show tables;

-- person tabele
-- ==============================================
DROP TABLE IF EXISTS person;
CREATE TABLE IF NOT EXISTS person
(
	per_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_ssn BINARY(64) NULL,
    per_mname BINARY(64) NULL,
    per_fname VARCHAR(15) NOT NULL,
    per_lname VARCHAR(30) NOT NULL,
    per_street VARCHAR(30) NOT NULL,
    per_city VARCHAR(30) NOT NULL,
    per_state CHAR(2) NOT NULL,
    per_zip VARCHAR(9) NOT NULL,
    per_email VARCHAR(100) NOT NULL,
    per_dob DATE NOT NULL,
    per_type ENUM('a','c','j') NOT NULL COMMENT 'a=attorney, c=client, j=judge',
    per_notes VARCHAR(255) NULL,
    PRIMARY KEY (per_id),
    UNIQUE INDEX ux_per_ssn (per_ssn ASC)
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- attorney table
-- =======================================
DROP TABLE IF EXISTS attorney;
CREATE TABLE IF NOT EXISTS attorney
(
	per_id SMALLINT UNSIGNED NOT NULL,
    aty_start_date DATE NOT NULL,
    aty_end_date DATE NULL DEFAULT NULL,
    aty_hourly_rate DECIMAL(5,2) NOT NULL,
    aty_years_in_practice TINYINT NOT NULL,
    aty_notes VARCHAR(255) NULL DEFAULT NULL,
    PRIMARY KEY (per_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_attorney_person
	 FOREIGN KEY (per_id)
     REFERENCES person (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- client table
-- ====================================
DROP TABLE IF EXISTS client;
CREATE TABLE IF NOT EXISTS client
(
	per_id SMALLINT UNSIGNED NOT NULL,
    cli_notes VARCHAR(255) NULL DEFAULT NULL,
    PRIMARY KEY (per_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_client_person
     FOREIGN KEY (per_id)
     REFERENCES person (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- court table
-- ====================================
DROP TABLE IF EXISTS court;
CREATE TABLE IF NOT EXISTS court
(
	crt_id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
    crt_name VARCHAR(45) NOT NULL,
    crt_street VARCHAR(30) NOT NULL,
    crt_city VARCHAR(30) NOT NULL,
    crt_state CHAR(2) NOT NULL,
    crt_zip CHAR(9) NOT NULL,
    crt_phone BIGINT NOT NULL,
    crt_email VARCHAR(100) NOT NULL,
    crt_url VARCHAR(100) NOT NULL,
    crt_notes VARCHAR(255) NULL,
    PRIMARY KEY (crt_id)
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- judge table
-- =======================================
DROP TABLE IF EXISTS judge;
CREATE TABLE IF NOT EXISTS judge
(
	per_id SMALLINT UNSIGNED NOT NULL,
    crt_id TINYINT UNSIGNED NULL DEFAULT NULL,
    jud_salary DECIMAL(8,2) NOT NULL,
    jud_years_in_practice TINYINT UNSIGNED NOT NULL,
    jud_notes VARCHAR(255) NULL DEFAULT NULL,
    PRIMARY KEY (per_id),
    
    INDEX idx_per_id (per_id ASC),
    INDEX idx_crt_id (crt_id ASC),
    
    CONSTRAINT fk_judge_person
     FOREIGN KEY (per_id)
     REFERENCES person (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE,
     
	CONSTRAINT fk_judge_court
     FOREIGN KEY (crt_id)
     REFERENCES court (crt_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- judge_hist table
-- ============================
DROP TABLE IF EXISTS judge_hist;
CREATE TABLE IF NOT EXISTS judge_hist
(
	jhs_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_id SMALLINT UNSIGNED NOT NULL,
    jhs_crt_id TINYINT NULL,
    jhs_date timestamp NOT NULL DEFAULT current_timestamp(),
    jhs_type ENUM('i','u','d') NOT NULL DEFAULT 'i',
    jhs_salary DECIMAL(8,2) NOT NULL,
    jhs_notes VARCHAR(255) NULL,
    PRIMARY KEY (jhs_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_judge_hist_judge
     FOREIGN KEY (per_id)
     REFERENCES judge (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


DROP TABLE IF EXISTS `case`;
CREATE TABLE IF NOT EXISTS `case`
(
	cse_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_id SMALLINT UNSIGNED NOT NULL,
    cse_type VARCHAR(45) NOT NULL,
    cse_description TEXT NOT NULL,
    cse_start_date DATE NOT NULL,
    cse_end_date DATE NULL,
    cse_notes VARCHAR(255) NULL,
    PRIMARY KEY (cse_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_court_case_judge
    FOREIGN KEY (per_id)
    REFERENCES judge (per_id)
    ON DELETE NO ACTION
    ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- bar exam table 
-- =============================================
DROP TABLE IF EXISTS bar;
CREATE TABLE IF NOT EXISTS bar
(
	bar_id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_id SMALLINT UNSIGNED NOT NULL,
    bar_name VARCHAR(45) NOT NULL,
    bar_notes VARCHAR(255) NULL,
    PRIMARY KEY (bar_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_bar_attorney
     FOREIGN KEY (per_id)
     REFERENCES attorney (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- specialty table
-- =======================================
DROP TABLE IF EXISTS specialty;
CREATE TABLE IF NOT EXISTS specialty
(
	spc_id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_id SMALLINT UNSIGNED NOT NULL,
    spc_type VARCHAR(45) NOT NULL,
    spc_notes VARCHAR(255) NULL,
    PRIMARY KEY (spc_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_specialty_attorney
     FOREIGN KEY (per_id)
     REFERENCES attorney (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- assignment table
-- =======================================
DROP TABLE IF EXISTS assignment;
CREATE TABLE IF NOT EXISTS assignment
(
	asn_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_cid SMALLINT UNSIGNED NOT NULL,
    per_aid SMALLINT UNSIGNED NOT NULL,
    cse_id SMALLINT UNSIGNED NOT NULL,
    asn_notes VARCHAR(255) NULL,
    PRIMARY KEY (asn_id),
    
    INDEX idx_per_cid (per_cid ASC),
    INDEX idx_per_aid (per_aid ASC),
    INDEX idx_cse_id (cse_id ASC),
    
    UNIQUE INDEX ux_per_cid_per_aid_cse_id (per_cid ASC, per_aid ASC, cse_id ASC),
    
    CONSTRAINT fk_assign_case
     FOREIGN KEY (cse_id)
     REFERENCES `case` (cse_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE,
     
	CONSTRAINT fk_assignment_client
     FOREIGN KEY (per_cid)
     REFERENCES client (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE,
     
	CONSTRAINT fk_assignment_attorney
     FOREIGN KEY (per_aid)
     REFERENCES attorney (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- phone table
-- =====================================
DROP TABLE IF EXISTS phone;
CREATE TABLE IF NOT EXISTS phone
(
	phn_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    per_id SMALLINT UNSIGNED NOT NULL,
    phn_num BIGINT UNSIGNED NOT NULL,
    phn_type ENUM('h','c','w','f') NOT NULL COMMENT 'home, cell, work, fax',
    phn_notes VARCHAR(255) NULL,
    PRIMARY KEY (phn_id),
    
    INDEX idx_per_id (per_id ASC),
    
    CONSTRAINT fk_phone_person
     FOREIGN KEY (per_id)
     REFERENCES person (per_id)
     ON DELETE NO ACTION
     ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET=utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

SHOW WARNINGS;


-- person table data
-- ========================================
START TRANSACTION;

INSERT INTO person 
(per_id, per_ssn, per_mname, per_fname, per_lname, per_street, per_city, per_state, per_zip, per_email, per_dob, per_type, per_notes)
VALUES 
(NULL, NULL, NULL, 'John', 'Doe', '123 Main St', 'Tallahassee', 'FL', '323011234', 'johndoe@gmail.com', '1985-06-15', 'c', NULL),
(NULL, NULL, NULL, 'Emily', 'Davis', '101 Birch Ln', 'Jacksonville', 'FL', '322015678', 'emilydavis@yahoo.com', '1995-07-20', 'c', NULL),
(NULL, NULL, NULL, 'Robert', 'Garcia', '404 Maple Ave', 'St. Petersburg', 'FL', '337019101', 'robertgarcia@gmail.com', '1975-11-22', 'c', NULL),
(NULL, NULL, NULL, 'Jessica', 'Rodriguez', '505 Elm St', 'Hialeah', 'FL', '330102345', 'jessicarodriguez@outlook.com', '1992-02-28', 'c', NULL),
(NULL, NULL, NULL, 'James', 'Thomas', '111 Aspen Rd', 'Sarasota', 'FL', '342306789', 'jamesthomas@gmail.com', '1979-05-17', 'c', NULL),
(NULL, NULL, NULL, 'Jane', 'Smith', '456 Oak Ave', 'Orlando', 'FL', '328011111', 'janesmith@gmail.com', '1990-09-25', 'a', NULL),
(NULL, NULL, NULL, 'David', 'Martinez', '202 Cedar Dr', 'Tampa', 'FL', '336012222', 'davidmartinez@outlook.com', '1982-12-05', 'a', NULL),
(NULL, NULL, NULL, 'Laura', 'Gonzalez', '707 Cypress Rd', 'Naples', 'FL', '341013333', 'lauragonzalez@yahoo.com', '1998-10-05', 'a', NULL),
(NULL, NULL, NULL, 'Matthew', 'Wilson', '808 Willow Dr', 'Clearwater', 'FL', '337554444', 'matthewwilson@gmail.com', '1987-06-30', 'a', NULL),
(NULL, NULL, NULL, 'Olivia', 'Moore', '222 Poplar Ave', 'Fort Myers', 'FL', '339015555', 'oliviamoore@outlook.com', '1996-11-08', 'a', NULL),
(NULL, NULL, NULL, 'Michael', 'Johnson', '789 Pine Rd', 'Miami', 'FL', '331016666', 'michaeljohnson@yahoo.com', '1978-03-10', 'j', NULL),
(NULL, NULL, NULL, 'Sarah', 'Lopez', '303 Spruce St', 'Fort Lauderdale', 'FL', '333017777', 'sarahlopez@gmail.com', '1988-04-18', 'j', NULL),
(NULL, NULL, NULL, 'Daniel', 'Hernandez', '606 Redwood Ct', 'Gainesville', 'FL', '326018888', 'danielhernandez@outlook.com', '1980-08-14', 'j', NULL),
(NULL, NULL, NULL, 'Sophia', 'Anderson', '909 Chestnut St', 'Boca Raton', 'FL', '334319999', 'sophiaanderson@yahoo.com', '1993-01-12', 'j', NULL),
(NULL, NULL, NULL,'William', 'White', '333 Sequoia St', 'West Palm Beach', 'FL', '334010000', 'williamwhite@gmail.com', '1984-09-29', 'j', NULL);

COMMIT;


-- phone table data
-- =====================================
START TRANSACTION;

INSERT INTO phone 
(phn_id, per_id, phn_num, phn_type, phn_notes)
VALUES 
(NULL, 1, 8501234567, 'h', NULL),
(NULL, 2, 9042345678, 'c', NULL),
(NULL, 3, 7273456789, 'w', NULL),
(NULL, 4, 7864567890, 'f', NULL),
(NULL, 5, 3055678901, 'h', NULL),
(NULL, 6, 3216789012, 'c', NULL),
(NULL, 7, 8137890123, 'w', NULL),
(NULL, 8, 4078901234, 'f', NULL),
(NULL, 9, 5619012345, 'h', NULL),
(NULL, 10, 2390123456, 'c', NULL),
(NULL, 11, 9541234567, 'w', NULL),
(NULL, 12, 3862345678, 'f', NULL),
(NULL, 13, 3523456789, 'h', NULL),
(NULL, 14, 7724567890, 'c', NULL),
(NULL, 15, 9045678901, 'w', NULL);

COMMIT;


-- client table data
-- ======================================
START TRANSACTION;

INSERT INTO client
(per_id, cli_notes)
VALUES
(1, NULL),
(2, NULL),
(3, NULL),
(4, NULL),
(5, NULL);

COMMIT; 


-- attorney table data
-- =======================================
START TRANSACTION;

INSERT INTO attorney
(per_id, aty_start_date, aty_end_date, aty_hourly_rate, aty_years_in_practice, aty_notes)
VALUES
(6, '2006-06-12', NULL, 85, 5, NULL),
(7, '2003-08-20', NULL, 130, 28, NULL),
(8, '2009-12-12', NULL, 70, 17, NULL),
(9, '2008-06-08', NULL, 78, 13, NULL),
(10, '2011-09-12', NULL, 60, 24, NULL);

COMMIT;


-- bar exam table data
-- ===================================
START TRANSACTION;

INSERT INTO bar 
(bar_id, per_id, bar_name, bar_notes)
VALUES 
(NULL, 6, 'Florida Bar Association', NULL),
(NULL, 7, 'Tampa Bay Legal Society', NULL),
(NULL, 8, 'Orlando Law Guild', NULL),
(NULL, 9, 'Miami-Dade Bar Association', NULL),
(NULL, 10, 'Georgia State Bar', NULL),
(NULL, 6, 'State Bar of Texas', NULL),
(NULL, 7, 'New York County Lawyers Association', NULL),
(NULL, 8, 'California Bar Association', NULL),
(NULL, 9, 'Illinois State Bar', NULL),
(NULL, 10, 'North Florida Bar', NULL),
(NULL, 6, 'Arizona Justice Association', NULL),
(NULL, 7, 'Washington State Bar', NULL),
(NULL, 8, 'Broward County Bar', NULL),
(NULL, 9, 'Gulf Coast Lawyers', NULL),
(NULL, 10, 'St. Petersburg Legal Society', NULL);


-- court table data
-- ===================================
START TRANSACTION;

INSERT INTO court 
(crt_id, crt_name, crt_street, crt_city, crt_state, crt_zip, crt_phone, crt_email, crt_url, crt_notes)
VALUES 
(NULL, 'Florida Supreme Court', '500 S Duval St', 'Tallahassee', 'FL', '323990250', 8504880125, 'info@flcourts.gov', 'https://www.floridasupremecourt.org', NULL),
(NULL, 'Los Angeles County Superior Court', '111 N Hill St', 'Los Angeles', 'CA', '900122510', 2138300800, 'info@lacourt.org', 'https://www.lacourt.org', NULL),
(NULL, 'New York Supreme Court', '60 Centre St', 'New York', 'NY', '100072400', 6463863600, 'info@nycourts.gov', 'https://www.nycourts.gov', NULL),
(NULL, 'Texas Supreme Court', '201 W 14th St', 'Austin', 'TX', '787012510', 5124631312, 'info@txcourts.gov', 'https://www.txcourts.gov', NULL),
(NULL, 'Illinois Supreme Court', '200 E Capitol Ave', 'Springfield', 'IL', '627012300', 2177822035, 'info@illinoiscourts.gov', 'https://www.illinoiscourts.gov', NULL);

COMMIT;


-- judge table data
-- =======================================
START TRANSACTION;

INSERT INTO judge
(per_id, crt_id, jud_salary, jud_years_in_practice, jud_notes)
VALUES
(11, 5, 150000, 10, NULL),
(12, 4, 185000, 3, NULL),
(13, 4, 135000, 2, NULL),
(14, 3, 170000, 6, NULL),
(15, 1, 120000, 1, NULL);

COMMIT;


-- judge_hist table data
-- ========================================
START TRANSACTION;

INSERT INTO judge_hist 
(jhs_id, per_id, jhs_crt_id, jhs_date, jhs_type, jhs_salary, jhs_notes)
VALUES 
(NULL, 11, 1, '2023-06-15', 'i', 95000, NULL),
(NULL, 12, 2, '2022-09-20', 'i', 105000, NULL),
(NULL, 13, 3, '2021-12-05', 'i', 98000, NULL),
(NULL, 14, 4, '2020-05-10', 'i', 110000, NULL),
(NULL, 15, 5, '2022-07-25', 'i', 102000, NULL),
(NULL, 11, 2, '2023-01-10', 'i', 99000, NULL),
(NULL, 12, 3, '2021-03-17', 'i', 104000, NULL),
(NULL, 13, 4, '2020-08-22', 'i', 106000, NULL),
(NULL, 14, 5, '2022-11-18', 'i', 100000, NULL),
(NULL, 15, 1, '2023-02-03', 'i', 108000, NULL);

COMMIT;


-- `case` table data
-- ======================================
START TRANSACTION;

INSERT INTO `case` 
(cse_id, per_id, cse_type, cse_description, cse_start_date, cse_end_date, cse_notes)
VALUES
(NULL, 11, 'Criminal', 'Defendant accused of robbery', '2023-05-01', '2023-05-10', NULL),
(NULL, 12, 'Civil', 'Lawsuit for property damage', '2022-08-15', '2022-09-01', NULL),
(NULL, 13, 'Family', 'Custody battle for child', '2021-07-10', '2021-07-20', NULL),
(NULL, 14, 'Criminal', 'Defendant accused of assault', '2020-03-05', '2020-03-20', NULL),
(NULL, 15, 'Civil', 'Class action lawsuit against corporation', '2022-12-01', '2023-01-15', NULL),
(NULL, 11, 'Criminal', 'Drug trafficking case', '2023-02-01', '2023-02-15', NULL),
(NULL, 12, 'Family', 'Divorce proceedings', '2021-11-01', '2021-11-15', NULL),
(NULL, 13, 'Civil', 'Personal injury lawsuit', '2020-06-01', '2020-06-15', NULL),
(NULL, 14, 'Criminal', 'Driving under the influence charge', '2022-09-05', '2022-09-20', NULL),
(NULL, 15, 'Family', 'Adoption proceedings', '2021-01-10', '2021-01-30', NULL);

COMMIT;


-- assignment table data
-- ====================================
START TRANSACTION;

INSERT INTO assignment
(asn_id, per_cid, per_aid, cse_id, asn_notes)
VALUES
(NULL, 1, 6, 7, NULL),
(NULL, 2, 6, 6, NULL),
(NULL, 3, 7, 2, NULL),
(NULL, 4, 8, 2, NULL),
(NULL, 5, 9, 5, NULL),
(NULL, 1, 10, 1, NULL),
(NULL, 2, 6, 3, NULL),
(NULL, 3, 7, 8, NULL),
(NULL, 4, 8, 8, NULL),
(NULL, 5, 9, 8, NULL),
(NULL, 4, 10, 4, NULL);

COMMIT;


-- specialty table inserts
-- =======================================
START TRANSACTION;

INSERT INTO specialty 
(spc_id, per_id, spc_type, spc_notes)
VALUES 
(NULL, 6, 'Criminal Law', 'Specializes in criminal defense cases'),
(NULL, 7, 'Corporate Law', 'Focuses on business and corporate legal services'),
(NULL, 8, 'Family Law', 'Handles divorce, custody, and family disputes'),
(NULL, 9, 'Intellectual Property', 'Specializes in patents and trademarks'),
(NULL, 10, 'Real Estate Law', 'Focuses on property transactions and disputes');

COMMIT;


-- hashing procedure
DROP PROCEDURE IF EXISTS CreatePersonSSN;
DELIMITER $$
CREATE PROCEDURE CreatePersonSSN()
BEGIN
	DECLARE x, y INT;
    SET x = 1;
    
    SELECT COUNT(*) into y FROM person;
    
    WHILE x <= y DO
    
		SET @salt=RANDOM_BYTES(64);
        SET @ran_num=FLOOR(RAND() * (999999999 - 111111111 + 1)) + 111111111;
        SET @ssn = unhex(sha2(concat(@salt, @ran_num), 512));
        
		UPDATE person
		set per_ssn=@ssn, per_mname=@salt
		where per_id=x;
    
		SET x = x + 1;
    END WHILE;
    
END$$
DELIMITER ;
call CreatePersonSSN();
    


-- sql insert and code report
SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'krf21';

SELECT now() as report_date, table_schema, table_name, table_rows
FROM information_schema.tables
NATURAL JOIN information_schema.columns
WHERE table_schema = 'krf21'
GROUP BY table_schema, table_name, table_rows
ORDER BY table_name;

-- results not showing until I pester them
select * from assignment;
select * from person;

analyze table assignment;
check table assignment;

analyze table `case`;
check table `case`;

analyze table judge;
analyze table specialty;
analyze table judge_hist;