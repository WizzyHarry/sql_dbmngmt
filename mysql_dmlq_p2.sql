use krf21;


-- Q1 Create a view that displays attorneys’ *full* names, *full* addresses, ages, hourly rates, the bar
-- names that they’ve passed, as well as their specialties, sort by attorneys’ last names.
drop VIEW if exists v_attorney_info;
CREATE VIEW v_attorney_info AS

	SELECT
    concat(per_lname, ", ", per_fname) as name,
    concat(per_street, ", ", per_city, ", ", per_state, " ", per_zip) as address,
    TIMESTAMPDIFF(year, per_dob, now()) as age,
    CONCAT('$', FORMAT(aty_hourly_rate, 2)) as hourly_rate,
    bar_name, spc_type
    FROM person
		NATURAL JOIN attorney
        NATURAL JOIN bar
        NATURAL JOIN specialty
        ORDER BY per_lname;
        
SELECT * FROM v_attorney_info;


-- Q2 Create a stored procedure that displays how many judges were born in each month of the year,
-- sorted by month
DROP PROCEDURE IF EXISTS sp_num_judges_born_by_month;
DELIMITER //
CREATE PROCEDURE sp_num_judges_born_by_month()
BEGIN
	SELECT month(per_dob) as month, monthname(per_dob) as month_name, count(*) as count
    FROM person
    NATURAL JOIN judge
    GROUP BY month_name
    ORDER BY month;
END //
DELIMITER ;

CALL sp_num_judges_born_by_month;


-- Q3 Create a stored procedure that displays *all* case types and descriptions, as well as judges’ *full*
-- names, *full* addresses, phone numbers, years in practice, for cases that they presided over, with
-- their start and end dates, sort by judges’ last names.
DROP PROCEDURE IF EXISTS sp_cases_and_judges;
DELIMITER //
CREATE PROCEDURE sp_cases_and_judges()
BEGIN
  SELECT per_id, cse_id, cse_type, cse_description,
  concat(per_fname, " ", per_lname) as name,
  concat('(',substring(phn_num, 1, 3), ')', substring(phn_num, 4, 3), '-', substring(phn_num, 7, 4)) as judge_office_num,
  phn_type,
  jud_years_in_practice,
  cse_start_date,
  cse_end_date
 FROM person
  NATURAL JOIN judge
  NATURAL JOIN `case`
  NATURAL JOIN phone
 WHERE per_type='j'
ORDER BY per_lname;
 
END //
DELIMITER ;

CALL sp_cases_and_judges;


-- Q4 Create a trigger that automatically adds a record to the judge history table for every record added
-- to the judge table.
DROP TRIGGER IF EXISTS trg_judge_history_after_insert;

DELIMITER //
CREATE TRIGGER trg_judge_history_after_insert
AFTER INSERT ON judge
FOR EACH ROW
BEGIN
	INSERT INTO judge_hist
    (per_id, jhs_crt_id, jhs_date, jhs_type, jhs_salary, jhs_notes)
    VALUES
    (
    NEW.per_id, NEW.crt_id, current_timestamp(), 'i', NEW.jud_salary,
    concat("modifying user: ", user(), " Notes: ", NEW.jud_notes)
    );
END //
DELIMITER ;


-- Q5 Create a trigger that automatically adds a record to the judge history table for every record
-- modified in the judge table.
DROP TRIGGER IF EXISTS trg_judge_history_after_update;
DELIMITER //
CREATE TRIGGER trg_judge_history_after_update
AFTER UPDATE ON judge
FOR EACH ROW
BEGIN
	INSERT INTO judge_hist
	(per_id, jhs_crt_id, jhs_date, jhs_type, jhs_salary, jhs_notes)
    VALUES
    (
    NEW.per_id, NEW.crt_id, current_timestamp(), 'u', NEW.jud_salary,
    concat("modifying user: ", user(), " Notes: ", NEW.jud_notes)
    );
END //
DELIMITER ;

UPDATE judge
SET jud_salary=190000, jud_notes='senior justice - longest serving member'
WHERE per_id = 16;


-- Q6 Create a one-time event that executes one hour following its creation, the event should add a
-- judge record (one more than the required five records), have the event call a stored procedure that
-- adds the record (name it one_time_add_judge)
DROP PROCEDURE IF EXISTS sp_add_judge_record;
DELIMITER //

CREATE PROCEDURE sp_add_judge_record()
BEGIN
	INSERT INTO judge
    (per_id, crt_id, jud_salary, jud_years_in_practice, jud_notes)
    VALUES
    (6, 1, 110000, 0, concat("New judge was former attorney. ", "Modifying event creator: ", current_user()));
END //
DELIMITER ;

SET GLOBAL event_schedular = ON;

DROP EVENT IF EXISTS one_time_add_judge;
DELIMITER //
CREATE EVENT IF NOT EXISTS one_time_add_judge
ON SCHEDULE
	AT NOW() + INTERVAL 5 SECOND
COMMENT 'adds a judge record only once'
DO
BEGIN
	CALL sp_add_judge_record();
END //

DELIMITER ;

CALL one_time_add_judge;