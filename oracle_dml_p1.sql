-- Oracle questions
-- 1. Display Oracle version (one method).
SELECT * FROM PRODUCT_COMPONENT_VERSION;

-- 2. Display Oracle version (another method).
SELECT *
FROM v$version
WHERE banner
LIKE 'Oracle%';

-- 3. Display current user.
SELECT user FROM dual;

-- 4. Display current day/time (formatted, and displaying AM/PM).
SELECT TO_CHAR(SYSDATE, 'MM-DD-YYYY HH12:MI:SS AM') "NOW"
FROM dual;

--5. Display your privileges.
SELECT * FROM USER_SYS_PRIVS;
SELECT * FROM USER_TAB_PRIVS;
SELECT * FROM USER_ROLE_PRIVS;

-- 6. Display all user tables.
SELECT OBJECT_NAME
  FROM USER_OBJECTS
 WHERE OBJECT_TYPE = 'TABLE';

-- 7. Display structure for each table.
describe customer;
describe commodity;
describe "order";

-- 8. List the customer number, last name, first name, and e-mail of every customer.
SELECT cus_id, cus_lname, cus_fname, cus_email
FROM customer;

-- 9. Same query as above, include street, city, state, and sort by state in descending order, and last
-- name in ascending order.
SELECT cus_id, cus_lname, cus_fname, cus_street, cus_city, cus_state, cus_email
FROM customer
ORDER BY cus_state DESC, cus_lname;

-- 10. What is the full name of customer number 3? Display last name first.
SELECT cus_lname, cus_fname
FROM customer
WHERE cus_id = 3;

-- 11. Find the customer number, last name, first name, and current balance for every customer whose
-- balance exceeds $1,000, sorted by largest to smallest balances.
SELECT cus_id, cus_lname, cus_fname, cus_balance
FROM customer
WHERE cus_balance > 1000
ORDER BY cus_balance DESC;

-- 12. List the name of every commodity, and its price (formatted to two decimal places, displaying $
-- sign), sorted by smallest to largest price
SELECT com_name, TO_CHAR(com_price, 'L99,999.99') as price_formatted
FROM commodity
ORDER BY com_price;

-- 13. Display all customers’ first and last names, streets, cities, states, and zip codes as follows (ordered by zip code descending)
SELECT (cus_lname || ', ' || cus_fname) as name,
(cus_street || ',' || cus_city || ',' || cus_state || '' || cus_zip) as address
FROM customer
ORDER BY cus_zip DESC;

-- 14.List all orders not including cereal  use subquery to find commodity id for cereal.
SELECT * FROM "order"
WHERE com_id not in (SELECT com_id FROM commodity where lower(com_name)='cereal');

-- 15. List the customer number, last name, first name, and balance for every customer whose balance is between $500 and $1,000, (format
-- currency to two decimal places, displaying $ sign).
SELECT cus_id, cus_lname, cus_fname, to_char(cus_balance, 'L99,999.99') as balance_formatted
FROM customer
WHERE cus_balance between 500 and 1000; 

-- 16. List the customer number, last name, first name, and balance for every customer whose balance is greater than the average balance,
-- (format currency to two decimal places, displaying $ sign).
SELECT cus_id, cus_lname, cus_fname, to_char(cus_balance, 'L99,999.99') as balance_formatted
FROM customer
WHERE cus_balance >
    (SELECT AVG(cus_balance) FROM customer);

-- 17. List the customer number, name, and *total* order amount for each customer sorted in descending *total* order amount, (format
-- currency to two decimal places, displaying $ sign), and include an alias “total orders” for the derived attribute.
SELECT cus_id, cus_lname, cus_fname, to_char(sum(ord_total_cost), 'L99,999.99') as "total orders"
FROM customer
    NATURAL JOIN "order"
    GROUP BY cus_id, cus_lname, cus_fname
    ORDER BY sum(ord_total_cost) DESC;

-- 18. List the customer number, last name, first name, and complete address of every customer who lives on a street with "Peach"
-- anywhere in the street name.
SELECT cus_id, cus_fname, cus_lname, cus_street, cus_city, cus_state, cus_zip
FROM customer
WHERE cus_street LIKE '%Peach%';

-- 19. List the customer number, name, and *total* order amount for each customer whose *total* order amount is greater than $1500, for
-- each customer sorted in descending *total* order amount, (format currency to two decimal places, displaying $ sign), and include an
-- alias “total orders” for the derived attribute.
SELECT cus_id, cus_lname, cus_fname, to_char(sum(ord_total_cost), 'L99,999.99') as "total orders"
FROM customer
    NATURAL JOIN "order"
  GROUP BY cus_id, cus_lname, cus_fname
  HAVING SUM(ord_total_cost) > 1500
  ORDER BY SUM(ord_total_cost) DESC;

-- 20. List the customer number, name, and number of units ordered for orders with 30, 40, or 50 units ordered.
SELECT cus_id, cus_lname, cus_fname, ord_num_units
FROM customer
    NATURAL JOIN "order"
  WHERE ord_num_units IN (30, 40, 50);

-- 21. Using EXISTS operator: List customer number, name, number of orders, minimum, maximum, and sum of their order total cost, only if
-- there are 5 or more customers in the customer table, (format currency to two decimal places, displaying $ sign).
SELECT
    cus_id, cus_lname, cus_fname
    count(*) as "number of orders",
    to_char(min(ord_total_cost),'L99,999.99') as "minimum order cost",
    to_char(max(ord_total_cost),'L99,999.99') as "maximum order cost",
    to_char(sum(ord_total_cost),'L99,999.99') as "total cost"
FROM customer
NATURAL JOIN "order"
WHERE EXISTS
    (SELECT COUNT(*) FROM customer HAVING COUNT(*) >= 5)
GROUP BY cus_id, cus_lname, cus_fname;

-- 22. Find aggregate values for customers:
-- (Note, difference between count(*) and count(cus_balance), one customer does not have a balance.)
SELECT
    COUNT(*),
    COUNT(cus_balance),
    SUM(cus_balance),
    AVG(cus_balance),
    MAX(cus_balance),
    MIN(cus_balance)
FROM customer;

-- 23. Find "how many" *unique* customers have orders.
SELECT COUNT(DISTINCT cus_id) FROM "order";

-- 24. List the customer number, name, commodity name, order number, and order amount for each customer order, sorted in descending
-- order amount, (format currency to two decimal places, displaying $ sign), and include an alias “order amount” for the derived
-- attribute.
SELECT cu.cus_id, cus_lname, cus_fname, com_name, ord_id, to_char(ord_total_cost,'L99,999.99') as "total cost"
FROM customer cu
    JOIN "order" o on o.cus_id=cu.cus_id
    JOIN commodity co on co.com_id=o.com_id
ORDER BY ord_total_cost DESC;

-- 25. Modify prices for DVD players to $99.
-- Note: First, *be sure* to SET DEFINE OFF (don't use a semi-colon on the end).
SET DEFINE OFF

SELECT * FROM commodity;

UPDATE commodity
SET com_price = 99
WHERE com_name = 'DVD & Player';

SELECT * FROM commodity