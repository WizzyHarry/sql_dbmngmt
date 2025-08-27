-- Insert Statements
-- -----------------------------------------------------
-- Data for table `krf21`.`job`
-- -----------------------------------------------------
START TRANSACTION;
USE `krf21`;
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'secretary', NULL);
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'Service Tech', NULL);
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'Manager', NULL);
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'Cashier', NULL);
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'Stock', NULL);
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'CEO', NULL);
INSERT INTO `krf21`.`job` (`job_id`, `job_title`, `job_notes`) VALUES (DEFAULT, 'Janitor', NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `krf21`.`employee`
-- -----------------------------------------------------
START TRANSACTION;
USE `krf21`;
INSERT INTO `krf21`.`employee` (`emp_id`, `job_id`, `emp_ssn`, `emp_fname`, `emp_lname`, `emp_dob`, `emp_start_date`, `emp_end_date`, `emp_salary`, `emp_street`, `emp_city`, `emp_state`, `emp_zip`, `emp_phone`, `emp_email`, `emp_notes`) VALUES (DEFAULT, 4, '000223333', 'Marsha', 'Fromm', '1978-03-09', '2000-01-01', '2008-05-05', 59000.00, 'Woodbridge Ln', 'Newark', 'NJ', '123456789', 2345678901, 'mfromm@gmail.com', NULL);
INSERT INTO `krf21`.`employee` (`emp_id`, `job_id`, `emp_ssn`, `emp_fname`, `emp_lname`, `emp_dob`, `emp_start_date`, `emp_end_date`, `emp_salary`, `emp_street`, `emp_city`, `emp_state`, `emp_zip`, `emp_phone`, `emp_email`, `emp_notes`) VALUES (DEFAULT, 2, '563247893', 'Marda', 'Mike', '1980-05-12', '2001-02-01', '2010-10-10', 78000.00, 'Tinturn Ave', 'St Augustine', 'FL', '234567891', 4873564304, 'mardamike@yahoo.com', NULL);
INSERT INTO `krf21`.`employee` (`emp_id`, `job_id`, `emp_ssn`, `emp_fname`, `emp_lname`, `emp_dob`, `emp_start_date`, `emp_end_date`, `emp_salary`, `emp_street`, `emp_city`, `emp_state`, `emp_zip`, `emp_phone`, `emp_email`, `emp_notes`) VALUES (DEFAULT, 3, '678901243', 'Daniel', 'Rocket', '1968-06-19', '1999-10-10', '2010-05-10', 96000.00, 'Eastwood Ave', 'Monopoly', 'FL', '783456874', 3209480294, 'danielrl@comcast.net', NULL);
INSERT INTO `krf21`.`employee` (`emp_id`, `job_id`, `emp_ssn`, `emp_fname`, `emp_lname`, `emp_dob`, `emp_start_date`, `emp_end_date`, `emp_salary`, `emp_street`, `emp_city`, `emp_state`, `emp_zip`, `emp_phone`, `emp_email`, `emp_notes`) VALUES (DEFAULT, 1, '124398545', 'Max', 'Mad', '1973-01-01', '1998-08-08', '2006-12-12', 115000.00, 'Ruined Land Rd', 'Desert', 'GA', '234628756', 2309587490, 'madmaxfury@gmail.com', NULL);
INSERT INTO `krf21`.`employee` (`emp_id`, `job_id`, `emp_ssn`, `emp_fname`, `emp_lname`, `emp_dob`, `emp_start_date`, `emp_end_date`, `emp_salary`, `emp_street`, `emp_city`, `emp_state`, `emp_zip`, `emp_phone`, `emp_email`, `emp_notes`) VALUES (DEFAULT, 5, '028395985', 'Andy', 'Wong', '1981-05-06', '2004-01-01', '2014-01-01', 99000.00, 'Swing St', 'Naru', 'FL', '872358232', 3970248925, 'andywong@yahoo.com', NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `krf21`.`emp_hist`
-- -----------------------------------------------------
START TRANSACTION;
USE `krf21`;
INSERT INTO `krf21`.`emp_hist` (`eht_id`, `emp_id`, `eht_date`, `eht_type`, `eht_job_id`, `eht_emp_salary`, `eht_usr_changed`, `eht_reason`, `eht_notes`) VALUES (DEFAULT, 1, DEFAULT, DEFAULT, 1, 80000.00, 'Thing1', 'Thing2', NULL);
INSERT INTO `krf21`.`emp_hist` (`eht_id`, `emp_id`, `eht_date`, `eht_type`, `eht_job_id`, `eht_emp_salary`, `eht_usr_changed`, `eht_reason`, `eht_notes`) VALUES (DEFAULT, 2, DEFAULT, DEFAULT, 2, 75000.00, 'Thing3', 'Thing4', NULL);
INSERT INTO `krf21`.`emp_hist` (`eht_id`, `emp_id`, `eht_date`, `eht_type`, `eht_job_id`, `eht_emp_salary`, `eht_usr_changed`, `eht_reason`, `eht_notes`) VALUES (DEFAULT, 3, DEFAULT, DEFAULT, 3, 95000.00, 'Thing7', 'Thing19', NULL);
INSERT INTO `krf21`.`emp_hist` (`eht_id`, `emp_id`, `eht_date`, `eht_type`, `eht_job_id`, `eht_emp_salary`, `eht_usr_changed`, `eht_reason`, `eht_notes`) VALUES (DEFAULT, 4, DEFAULT, DEFAULT, 4, 115000.00, 'Thing12', 'Thing0', NULL);
INSERT INTO `krf21`.`emp_hist` (`eht_id`, `emp_id`, `eht_date`, `eht_type`, `eht_job_id`, `eht_emp_salary`, `eht_usr_changed`, `eht_reason`, `eht_notes`) VALUES (DEFAULT, 5, DEFAULT, DEFAULT, 5, 30000.00, 'Thing-1', 'Thing5', NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `krf21`.`benefit`
-- -----------------------------------------------------
START TRANSACTION;
USE `krf21`;
INSERT INTO `krf21`.`benefit` (`ben_id`, `ben_name`, `ben_notes`) VALUES (DEFAULT, 'medical', NULL);
INSERT INTO `krf21`.`benefit` (`ben_id`, `ben_name`, `ben_notes`) VALUES (DEFAULT, 'dental', NULL);
INSERT INTO `krf21`.`benefit` (`ben_id`, `ben_name`, `ben_notes`) VALUES (DEFAULT, 'long-term disability', NULL);
INSERT INTO `krf21`.`benefit` (`ben_id`, `ben_name`, `ben_notes`) VALUES (DEFAULT, '401k', NULL);
INSERT INTO `krf21`.`benefit` (`ben_id`, `ben_name`, `ben_notes`) VALUES (DEFAULT, 'term life insurance', NULL);
INSERT INTO `krf21`.`benefit` (`ben_id`, `ben_name`, `ben_notes`) VALUES (DEFAULT, 'vision', NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `krf21`.`dependent`
-- -----------------------------------------------------
START TRANSACTION;
USE `krf21`;
INSERT INTO `krf21`.`dependent` (`dep_id`, `emp_id`, `dep_added`, `dep_ssn`, `dep_fname`, `dep_lname`, `dep_dob`, `dep_relation`, `dep_street`, `dep_city`, `dep_state`, `dep_zip`, `dep_phone`, `dep_email`, `dep_notes`) VALUES (DEFAULT, 1, '1995-12-12', '874349876', 'Gale', 'Stewart', '1950-08-20', 'Guardian', 'Holly Lane', 'Tampa', 'FL', '657429502', 7685930294, NULL, NULL);
INSERT INTO `krf21`.`dependent` (`dep_id`, `emp_id`, `dep_added`, `dep_ssn`, `dep_fname`, `dep_lname`, `dep_dob`, `dep_relation`, `dep_street`, `dep_city`, `dep_state`, `dep_zip`, `dep_phone`, `dep_email`, `dep_notes`) VALUES (DEFAULT, 2, '1995-12-12', '238964232', 'Trent', 'Turfield', '1962-06-23', 'Guardian', 'Westwood Rd', 'Miami', 'FL', '346283253', 3897249281, NULL, NULL);
INSERT INTO `krf21`.`dependent` (`dep_id`, `emp_id`, `dep_added`, `dep_ssn`, `dep_fname`, `dep_lname`, `dep_dob`, `dep_relation`, `dep_street`, `dep_city`, `dep_state`, `dep_zip`, `dep_phone`, `dep_email`, `dep_notes`) VALUES (DEFAULT, 3, '1995-12-12', '327462372', 'Earl', 'Smith', '1949-03-21', 'Parent', 'Backwood Bacon St', 'Oakland', 'CA', '237486238', 1230983573, NULL, NULL);
INSERT INTO `krf21`.`dependent` (`dep_id`, `emp_id`, `dep_added`, `dep_ssn`, `dep_fname`, `dep_lname`, `dep_dob`, `dep_relation`, `dep_street`, `dep_city`, `dep_state`, `dep_zip`, `dep_phone`, `dep_email`, `dep_notes`) VALUES (DEFAULT, 4, '1995-12-12', '382964287', 'Doc', 'Hudson', '1955-12-25', 'Adam', 'Road Rd', 'Jacksonville', 'FL', '329564238', 1934652383, NULL, NULL);
INSERT INTO `krf21`.`dependent` (`dep_id`, `emp_id`, `dep_added`, `dep_ssn`, `dep_fname`, `dep_lname`, `dep_dob`, `dep_relation`, `dep_street`, `dep_city`, `dep_state`, `dep_zip`, `dep_phone`, `dep_email`, `dep_notes`) VALUES (DEFAULT, 5, '1995-12-12', '327562451', 'Henry', 'Hemp', '1959-06-01', 'Parent', 'Turn Tin Lane', 'Tallahassee', 'FL', '398723421', 3445680944, NULL, NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `krf21`.`plan`
-- -----------------------------------------------------
START TRANSACTION;
USE `krf21`;
INSERT INTO `krf21`.`plan` (`pln_id`, `emp_id`, `ben_id`, `pln_type`, `pln_cost`, `pln_election_date`, `pln_notes`) VALUES (DEFAULT, 1, 3, 'family', 250.00, '2000-01-01', NULL);
INSERT INTO `krf21`.`plan` (`pln_id`, `emp_id`, `ben_id`, `pln_type`, `pln_cost`, `pln_election_date`, `pln_notes`) VALUES (DEFAULT, 2, 5, 'family', 450.00, '2000-01-01', NULL);
INSERT INTO `krf21`.`plan` (`pln_id`, `emp_id`, `ben_id`, `pln_type`, `pln_cost`, `pln_election_date`, `pln_notes`) VALUES (DEFAULT, 3, 3, 'family', 100.00, '2000-01-01', NULL);
INSERT INTO `krf21`.`plan` (`pln_id`, `emp_id`, `ben_id`, `pln_type`, `pln_cost`, `pln_election_date`, `pln_notes`) VALUES (DEFAULT, 4, 2, 'spouse', 1200.00, '2000-01-01', NULL);
INSERT INTO `krf21`.`plan` (`pln_id`, `emp_id`, `ben_id`, `pln_type`, `pln_cost`, `pln_election_date`, `pln_notes`) VALUES (DEFAULT, 5, 1, 'single', 700.00, '2000-01-01', NULL);

COMMIT;



-- Q1 old style join
SELECT emp_id, emp_fname, emp_lname,
 CONCAT(emp_street, ", ", emp_city, ", ", emp_state, ", ", substring(emp_zip,1,5), "-", substring(emp_zip,6,4)) as address,
 CONCAT('(', substring(emp_phone,1,3), ')',substring(emp_phone,4,3), "-",substring(emp_phone,7,4)) as phone_number,
 CONCAT(substring(emp_ssn,1,3), '-',substring(emp_ssn,4,2), '-',substring(emp_ssn,6,4)) as emp_ssn, job_title
FROM job as j, employee as e
where j.job_id = e.job_id
ORDER BY emp_lname desc;


-- Q2 salaries and jobs had, old style join
SELECT e.emp_id, emp_fname, emp_lname, eht_date, eht_job_id, job_title, eht_emp_salary, eht_notes
FROM employee e, emp_hist h, job j
WHERE e.emp_id = h.emp_id
    AND eht_job_id = j.job_id
ORDER BY emp_id, eht_date;

-- Q3 employee and dependent full names, DOBs, relationships, and ages of both employee and respective dependent(s), sort by employee last name in ascending order, use natural join
-- space in script is not required
SELECT emp_fname, emp_lname, emp_dob,
TIMESTAMPDIFF(year, emp_dob, curdate()) as emp_age,

dep_fname, dep_lname, dep_relation, dep_dob,
TIMESTAMPDIFF(year, dep_dob, curdate()) AS dep_age
FROM employee
    NATURAL JOIN dependent
ORDER BY emp_lname;

-- Q4 Create a transaction that updates job ID 1 to the following title “owner,” w/o the quotation marks, display the job records before and after the change, inside the transaction
-- MYSQL keyword START, SQLserver BEGIN
START transaction;
    SELECT * FROM job

    UPDATE job
    SET job_title='owner'
    WHERE job_id=1;

    SELECT * FROM job;
COMMIT;

-- Q5 Create a stored procedure that adds one record to the benefit table with the following values: benefit name “new benefit,” benefit notes “testing,”
-- both attribute values w/o the quotation marks, display the benefit records before and after the change, inside the stored procedure
DROP PROCEDURE IF EXISTS insert_benefit;
DELIMITER //
CREATE PROCEDURE insert_benefit()

BEGIN
    SELECT * FROM benefit;

    INSERT INTO benefit
    (ben_name, ben_notes)
    values
    ('new benefit','testing');
END //
DELIMITER;

CALL insert_benefit();

-- Q6 List employees’ and dependents’ names and social security numbers, also include employees’ e-mail addresses, dependents’ mailing addresses, and dependents’ phone numbers.
-- *MUST* display *ALL* employee data, even where there are no associated dependent values
-- workbench still down, is emp_city right in 5th concat?
SELECT 
    emp_id,
    CONCAT(emp_lname, ", ", emp_fname) AS employee,
    CONCAT(SUBSTRING(emp_ssn, 1, 3), '-', SUBSTRING(emp_ssn, 4, 2), '-', SUBSTRING(emp_ssn, 6, 4)) AS emp_ssn,
    emp_email AS email,
    CONCAT(dep_lname, ", ", dep_fname) AS dependent,
    CONCAT(SUBSTRING(dep_ssn, 1, 3), '-', SUBSTRING(dep_ssn, 4, 2), '-', SUBSTRING(dep_ssn, 6, 4)) AS dep_ssn,
    CONCAT(dep_street, ", ", emp_city, ", ", dep_state, " ", SUBSTRING(dep_zip, 1, 5), '-', SUBSTRING(dep_zip, 6, 4)) AS address,
    CONCAT('(', SUBSTRING(dep_phone, 1, 3), ')', SUBSTRING(dep_phone, 4, 3), '-', SUBSTRING(dep_phone, 7, 4)) AS phone_number
FROM 
    employee
NATURAL LEFT OUTER JOIN dependent
ORDER BY 
    emp_lname;

-- Q7 Create “after insert on employee” trigger that automatically creates an audit record in the emp_hist table
DELIMITER //
CREATE trigger trg_employee_after_insert
 AFTER INSERT on employee
 FOR EACH ROW
 BEGIN
  INSERT INTO emp_hist
  (emp_id, eht_date, eht_type, eht_job_id, eht_emp_salary, eht_usr_changed, eht_reason, eht_notes)
  values
  (NEW.emp_id, now(), 'i', NEW.job_id, NEW.emp_salary, user(), "new employee", NEW.emp_notes);
 END //
DELIMITER ;

-- test tables b4 insert trigger
select * from employee;
select * from emp_hist;

-- test trigger (add new employee record)
INSERT INTO employee
(job_id, emp_ssn, emp_fname, emp_lname, emp_dob, emp_start_date, emp_end_date, emp_salary, emp_street, emp_city, emp_state, emp_zip, emp_phone, emp_email, emp_notes)
values
(3, 789123456, 'Rocky', 'Adrian', '1976-07-25', '1999-11-07', null, 59000.00, '457 Mockingbird Ln', 'Boise', 'IO', 837074532, 9876544321, 'rbalboa@aol.com', 'meat packer');

-- test tables after insert trigger
select * from employee;
select * from emp_hist;

-- Q8 Return a history of all unique job IDs, the number of times each job ID appears, sorted in ascending order by the number of times each job ID appears, then by job ID in descending order.
SELECT count(eht_id), eht_job_id
FROM emp_hist
GROUP BY eht_job_id
ORDER BY count(eht_id), eht_job_id desc;

-- Q9 Return a history of all unique job IDs that appear *more than once*, sorted in ascending order by job ID
SELECT count(eht_id), eht_job_id
FROM emp_hist
GROUP BY eht_job_id
HAVING count(eht_id) > 1
ORDER BY eht_job_id;
