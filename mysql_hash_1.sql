drop database if exists krf21;
create database if not exists krf21;
use krf21;

-- company table
DROP TABLE IF EXISTS company;
CREATE TABLE IF NOT EXISTS company
(
    cmp_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    cmp_type enum('C-Corp','S-Corp','Non-Profit-Corp','LLC','Partnership'),
    cmp_street VARCHAR(30) NOT NULL,
    cmp_city VARCHAR(30) NOT NULL,
    cmp_state CHAR(2) NOT NULL,
    cmp_zip CHAR(9) NOT NULL COMMENT 'no dashes',
    cmp_phone BIGINT UNSIGNED NOT NULL,
    cmp_ytd_sales DECIMAL(10,2) NOT NULL,
    cmp_email VARCHAR(100) NULL,
    cmp_url VARCHAR(100) NULL,
    cmp_notes VARCHAR(255) NULL,
    PRIMARY KEY (cmp_id)
)
ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

SHOW WARNINGS;

INSERT INTO company
VALUES
(null,'C-Corp','200 Red Rd','Tampa','FL','765745362','4573848302','790000.00','wallpainter@co.com','wallpainter.co',null),
(null,'S-Corp','1282 West Clover Ln','St Johns','FL','123456789','9876543210','670000.00','dannysdental@wallstreet.com','dannysdental.com',null),
(null,'Non-Profit-Corp','67 Yarn Yard','Atlanta','GA','234567891','2345678901','240000.00','yarnyarn@yahoo.com','yarnsyarn.com',null),
(null,'S-Corp','1234 Halls Ave','Austin','TX','345678912','3456789012','550000.00','mousepad@comcast.net','squeakmouse.net',null),
(null,'C-Corp','556 Andrew Rd','Madison','WI','567891234','6789012345','876000.00','tires.co@gmail.com','tires.co',null);

SHOW WARNINGS;



-- customer table
DROP TABLE IF EXISTS customer;
CREATE TABLE IF NOT EXISTS customer
(
    cus_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    cmp_id INT UNSIGNED NOT NULL,
    cus_ssn binary(64) NOT NULL,
    cus_middle binary(64) NOT NULL, -- confused
    cus_type enum('Loyal','Discount','Impulse','Need-Based','Wandering'),
    cus_first VARCHAR(15) NOT NULL,
    cus_last VARCHAR(30) NOT NULL,
    cus_street VARCHAR(30) NULL,
    cus_city VARCHAR(30) NULL,
    cus_state CHAR(2) NULL,
    cus_zip CHAR(9) NULL,
    cus_phone BIGINT UNSIGNED NOT NULL,
    cus_email VARCHAR(100) NULL,
    cus_balance DECIMAL(7,2) NULL,
    cus_tot_sales DECIMAL(7,2) NULL,
    cus_notes VARCHAR(255) NULL,
    PRIMARY KEY (cus_id),

    UNIQUE INDEX ux_cus_ssn (cus_ssn ASC),
    INDEX idx_cmp_id (cmp_id ASC),



    CONSTRAINT fk_customer_company
        FOREIGN KEY (cmp_id)
        REFERENCES company (cmp_id)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
)
ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

SHOW WARNINGS;

-- salting and hasing
set @salt=RANDOM_BYTES(64);

INSERT INTO customer
VALUES
(null,2,unhex(SHA2(CONCAT(@salt, 000456789),512)),@salt,'Discount','Dennis','Hemmingway','Cough Drop City','Tampa','FL','912345678','3489793294','dennishem@gmail.com','5000.00','65000.00',null),
(null,3,unhex(SHA2(CONCAT(@salt, 001456789),512)),@salt,'Impulse','Ernest','Toothless','812 Lamp Ln','Athens','GA','859393869','45259856320','howtotrainernest@yahoo.com','7500.00','45000.00',null),
(null,1,unhex(SHA2(CONCAT(@salt, 002456789),512)),@salt,'Need-Based','Adam','Dimasco','900 North Meetingway','Tulsa','OK','696352841','8754856215','adamdima@gmail.com','3250.00','68000.00',null),
(null,4,unhex(SHA2(CONCAT(@salt, 003456789),512)),@salt,'Loyal','Eve','Alex','308 Dinosaur Dr','Mrytle Beach','NC','458632584','5487469582','alexeve@comcast.net','6500.00','72000.00',null),
(null,5,unhex(SHA2(CONCAT(@salt, 004456789),512)),@salt,'Discount','Sarah','Bander','443 Penny Rd','Newark','NJ','568536254','9854752652','sarahbands@godaddy.co','4800.00','87000.00',null);

SHOW WARNINGS;
-- set_foreign_key_checks = 1;
