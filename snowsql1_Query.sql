-- Create a query that joins the Bookings table with the Customers and Flights tables to retrieve a complete list of bookings, including customer names and flight destinations.
SELECT c.firstName, c.lastName, a.code, a.city, a.state, b.bookingDate, b.totalFare, b.milesEarned
FROM BOOKINGS b
JOIN CUSTOMERS c ON b.customerid = c.customerid
JOIN TICKETS t ON b.bookingid = t.BOOKINGID
JOIN FLIGHTS f ON t.FLIGHTID = f.flightid
JOIN AIRPORT a ON f.destination = a.AIRPORTCODE
ORDER BY c.customerid;


-- Create a query to find the most booked flight destination.
SELECT a.code AS destination, COUNT(*) AS bookings
FROM tickets t
JOIN FLIGHTS f ON t.FLIGHTID = f.flightid
JOIN AIRPORT a ON f.destination = a.airportcode
GROUP BY a.code
ORDER BY bookings DESC
LIMIT 1;


-- Implement a query that shows customers who have booked flights but are not currently part of any loyalty program by utilizing left joins and filters.
SELECT c.firstName, c.lastName, b.bookingDate
FROM CUSTOMERS c
LEFT JOIN BOOKINGS b ON c.customerid = b.customerid
LEFT JOIN LOYALTYMEMBER lm ON c.customerid = lm.customerid
WHERE b.bookingID IS NOT NULL AND lm.loyaltyid IS NULL;


-- Create a view to display all booked flights for a specific customer using their CustomerID.
CREATE OR REPLACE VIEW CustomerFlights AS
SELECT c.CustomerID, b.bookingid, c.firstName, c.lastName, ao.code AS origin, ad.code AS destination, f.departure
FROM CUSTOMERS c
JOIN bookings b ON b.customerid = c.customerid
JOIN tickets t ON b.bookingid = t.bookingid
JOIN flights f ON t.flightID = f.flightid
JOIN AIRPORT ao ON f.origin = ao.airportcode
JOIN AIRPORT ad ON f.destination = ad.airportcode;

SELECT * FROM CustomerFlights WHERE CUSTOMERID = 7;
-- Having the additional entity tickets adds complexity to some queries due to the additonal joins needed.
-- It can also shorten other queries depending on the need, for example finding the most booked flight destination


-- Create a view to show all active bookings, including customer names, flight details, and booking class. Ensure to filter out any bookings where the flight status is "Cancelled."
CREATE OR REPLACE VIEW ActiveBookings AS
SELECT b.BookingID, c.firstName, c.lastName, t.seatClass, t.ticketFare, f.departure, f.arrival, ao.code AS origin, ad.code AS destination, o.status 
FROM bookings b
JOIN CUSTOMERS c ON b.customerid = c.customerid
JOIN TICKETS t ON b.bookingid = t.BookingID
JOIN FLIGHTS f ON t.flightID = f.flightid
JOIN OPERATIONS o ON f.flightid = o.flightid
JOIN AIRPORT ao ON f.origin = ao.airportcode
JOIN AIRPORT ad ON f.destination = ad.airportcode
WHERE o.status <> 'Cancelled'; -- similar to !=, using <> means not equal to

SELECT * FROM ACTIVEBOOKINGS;

-- Create a view that consolidates customer information with their associated loyalty program details. This view should return the customer’s full name, loyalty program description, and the duration of their loyalty.
-- In the datediff function, using COALESCE() with the endDate accounts for values where they have an active program. Setting the endDate to the current date for querying
CREATE OR REPLACE VIEW CustomerLoyalty AS
SELECT c.firstName, c.lastName, lp.description, DATEDIFF('day', lm.startDate, COALESCE(lm.endDate, CURRENT_DATE)) as duration
FROM CUSTOMERS c
LEFT JOIN loyaltymember lm ON c.customerid = lm.customerid
LEFT JOIN LOYALTYPROGRAM lp ON lm.loyaltyid = lp.loyaltyid;

SELECT * FROM CustomerLoyalty;


-- Create a view to show customer information of customers who belong to the top loyalty program. Include information about their bookings, such as their most frequent destination, preferred day and time to fly
CREATE OR REPLACE VIEW TopLoyalty AS
WITH Rankings AS (
    SELECT
        c.firstName,
        c.lastName,
        ad.code AS destination,
        DAYOFWEEK(f.departure) AS dow,
        CASE 
            WHEN DATE_PART('hour', f.departure) BETWEEN 5 AND 11 THEN 1
            WHEN DATE_PART('hour', f.departure) BETWEEN 12 AND 17 THEN 2
            ELSE 3
        END AS timeframes
    FROM Customers c
    JOIN LoyaltyMember lm ON c.CustomerID = lm.CustomerID
    JOIN LoyaltyProgram lp ON lm.LoyaltyID = lp.LoyaltyID
    JOIN Bookings b ON c.CustomerID = b.CustomerID
    JOIN Tickets t ON b.BookingID = t.BookingID
    JOIN Flights f ON t.FlightID = f.FlightID
    JOIN Airport ad ON f.destination = ad.AirportCode
    WHERE lp.proType = 'Plat'
)
SELECT
    firstName,
    lastName,
    MODE(destination) AS favDestination, -- Mode relates to frequency, it is pulling the most frequent of x occurences
    MODE(dow) AS favDay,                 -- The day of week function is being used to pulled the exact day and the conditional expression is used for the timeframe
    MODE(timeframes) AS favTime
FROM Rankings
GROUP BY firstName, lastName;

SELECT * FROM toployalty;


-- Utilize a window function to rank customers based on the total number of flights booked in descending order, and display this alongside their names.
SELECT c.CustomerID, c.firstName, c.lastName, COUNT(t.ticketID) as NumFlights,
        RANK () OVER (ORDER BY COUNT(t.ticketID) DESC) AS numRanks
FROM customers c
JOIN bookings b ON c.customerid = b.customerid
JOIN tickets t ON b.bookingid = t.BOOKINGID
GROUP BY c.CustomerID, c.firstname, c.lastname
ORDER BY numRanks DESC;
-- I was running into a groupby problem just like the one I encountered here on the most recent quiz. 
-- 'SQL compilation error: error line 586 at position 7 'C.CUSTOMERID' in select clause is neither an aggregate nor in the group by clause.'
-- By grouping by all the selected fields the query was able to compile


-- Write a query using Common Table Expressions (CTE) to find the number of flights each customer has booked.
-- Write a CTE to calculate the number of bookings each customer makes and display their full names. Include the total count of bookings alongside each customer's name.
-- Output will look the same for both questions
WITH NumBookings AS (
SELECT c.firstName, c.lastName, b.BookingID
FROM customers c 
JOIN bookings b ON c.customerid = b.customerid
),
CusTrips AS (
SELECT nb.firstName, nb.lastName, COUNT(t.ticketID) as numFlights
FROM NumBookings nb
JOIN tickets t ON nb.BookingID = t.BookingID
GROUP BY nb.firstName, nb.lastName
)
SELECT * FROM CusTrips
ORDER BY numFlights DESC;


-- Write a UDF named airline_net_revenue that returns the airline’s net revenue from a booking, given the booking fare and the booking date. The revenue share depends on the month of the booking: Months 3–9 (Mar–Sep): airline keeps 45% of fare. Month 12 (Dec): airline keeps 38% of fare. All other months (Jan–Feb, Oct–Nov): airline keeps 50% of fare. Using airline_net_revenue, write an SQL query that reports BookingID, CustomerID, Fare, NetRevenue for each booking and another query that aggregates total revenue per customer
CREATE OR REPLACE FUNCTION airline_net_revenue (fare FLOAT, bookDate DATE)
RETURNS FLOAT
LANGUAGE SQL
AS
$$
    CASE
        WHEN MONTH(bookDate) BETWEEN 3 AND 9 THEN fare * 0.45
        WHEN MONTH(bookDATE) = 12 THEN fare * 0.38
        ELSE fare * 0.5
    END
$$;
-- Learning that the attributes in SQL functions are placeholders to be called upon to fill with a true variable gave me great insight into how functions work in coding as a whole. I used to be under the impression that the attributes being called had to be declared the same name elsewhere. 

-- Each booking
SELECT BookingID, CustomerID, totalFare, airline_net_revenue(totalFare, bookingDate) AS Revenue
FROM BOOKINGS
ORDER BY BookingID;

-- Per customer
SELECT CustomerID, SUM(airline_net_revenue(totalFare, bookingDate)) AS TotalRevenue
FROM BOOKINGS
GROUP BY CustomerID
ORDER BY TotalRevenue DESC;


-- Create a stored procedure update_july_miles(target_year INT) that updates Bookings.MilesEarned for all bookings in July of 2025 by applying a 1.2x multiplier to the earned miles.The procedure should only touch July 2025 rows. To keep track of the original miles, create a new column called Miles on the booking table that will store the original miles and update all rows using the distance field from the flights table
ALTER TABLE BOOKINGS ADD COLUMN Miles FLOAT;

UPDATE BOOKINGS b
SET Miles = f.distance
FROM tickets t
JOIN FLIGHTS f ON t.FLIGHTID = f.flightid
WHERE b.BookingID = t.BOOKINGID;

SELECT * FROM BOOKINGS;

CREATE OR REPLACE PROCEDURE update_july_miles(target_year INT)
RETURNS STRING
LANGUAGE SQL
AS
$$
BEGIN
    UPDATE Bookings b
    SET milesEarned = milesEarned * 1.2
    WHERE MONTH(b.bookingDate) = 7 AND YEAR(b.bookingDate) = :target_year;
    RETURN 'Updated Miles for July in ' || :target_year;
END;
$$;

-- All my data is for 2024
CALL update_july_miles(2024);

SELECT * FROM BOOKINGS;