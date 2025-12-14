-- HW 2 Flip Flop Airlines
-- Keith Faunce
USE ROLE STUDENT_CHIPMUNK;
USE WAREHOUSE ANIMAL_TASK_WH;
CREATE OR REPLACE DATABASE CHIPMUNK_HW;
USE DATABASE CHIPMUNK_HW;
CREATE OR REPLACE SCHEMA CHIPMUNK_HW.CHIPMUNK_SCHEMA;
USE CHIPMUNK_HW.CHIPMUNK_SCHEMA;

-- Table Creation

CREATE OR REPLACE TABLE Airport (AirportCode INT IDENTITY PRIMARY KEY
                        ,code CHAR (3)
                        ,city VARCHAR (30)
                        ,state CHAR (2)
                        ,country VARCHAR (30)
                        ,timezone VARCHAR (7)
);

CREATE OR REPLACE TABLE Flights (FlightID INT IDENTITY PRIMARY KEY
                        ,origin INT FOREIGN KEY REFERENCES Airport (AirportCode)
                        ,destination INT FOREIGN KEY REFERENCES Airport (AirportCode)
                        ,airline VARCHAR (30)
                        ,departure DATETIME
                        ,arrival DATETIME
                        ,duration FLOAT
                        ,distance FLOAT
);

CREATE OR REPLACE TABLE Aircraft (AircraftID INT IDENTITY PRIMARY KEY
                        ,model VARCHAR (20)
                        ,manufacturer VARCHAR (40)
                        ,seatCapacity INT
);


CREATE OR REPLACE TABLE Maintenance (MaintenanceID INT IDENTITY PRIMARY KEY
                        ,AircraftID INT FOREIGN KEY REFERENCES Aircraft (AircraftID)
                        ,eventType VARCHAR (50)
                        ,reportedAt DATETIME
                        ,completedAt DATETIME
                        ,grounded BOOLEAN
                        ,notes VARCHAR (255)
);

CREATE OR REPLACE TABLE Operations (OperationID INT IDENTITY PRIMARY KEY
                        ,FlightID INT FOREIGN KEY REFERENCES Flights (FlightID)
                        ,AircraftID INT FOREIGN KEY REFERENCES Aircraft (AircraftID)
                        ,status VARCHAR (30)
                        ,gate VARCHAR (7)
                        ,crewNum INT
);

CREATE OR REPLACE TABLE Employee (EmpID INT IDENTITY PRIMARY KEY
                        ,firstName VARCHAR (30)
                        ,lastName VARCHAR (40)
                        ,currentRole VARCHAR (30)
                        ,status VARCHAR (20)
                        ,currentRoleStart DATE
);

CREATE OR REPLACE TABLE EmpHist (EmpHistID INT IDENTITY PRIMARY KEY
                        ,EmpID INT FOREIGN KEY REFERENCES Employee (EmpID)
                        ,periodStart DATE
                        ,periodEnd DATE
                        ,wage FLOAT
                        ,periodRole VARCHAR (30)
);

CREATE OR REPLACE TABLE FlightCrewAssignment (FlightCrewAssignID INT IDENTITY PRIMARY KEY
                        ,FlightID INT FOREIGN KEY REFERENCES Flights (FlightID)
                        ,EmpID INT FOREIGN KEY REFERENCES Employee (EmpID)
                        ,duty VARCHAR (30)
                        ,reportTime DATETIME
                        ,releaseTime DATETIME
);

CREATE OR REPLACE TABLE LoyaltyProgram (LoyaltyID INT IDENTITY PRIMARY KEY
                        ,proType VARCHAR (5)
                        ,monthPrice FLOAT
                        ,description VARCHAR (255)
);

CREATE OR REPLACE TABLE Customers (CustomerID INT IDENTITY PRIMARY KEY
                        ,firstName VARCHAR (30)
                        ,lastName VARCHAR (40)
                        ,gender CHAR(1)
                        ,email VARCHAR (40)
                        ,phoneNum VARCHAR (9)
                        ,countryCode VARCHAR (5)
                        ,dob DATE
);

CREATE OR REPLACE TABLE LoyaltyMember (
                        CustomerID INT FOREIGN KEY REFERENCES Customers (CustomerID)
                        ,LoyaltyID INT FOREIGN KEY REFERENCES LoyaltyProgram (LoyaltyID)
                        ,startDate DATE
                        ,endDate DATE
                        ,PRIMARY KEY (CustomerID, LoyaltyID)
);

CREATE OR REPLACE TABLE Bookings (BookingID INT IDENTITY PRIMARY KEY
                        ,CustomerID INT FOREIGN KEY REFERENCES Customers (CustomerID)
                        ,EmpID INT FOREIGN KEY REFERENCES Employee (EmpID)
                        ,bookingDate DATETIME
                        ,totalFare FLOAT
                        ,milesEarned FLOAT
);

CREATE OR REPLACE TABLE Tickets (TicketID INT IDENTITY PRIMARY KEY
                        ,BookingID INT FOREIGN KEY REFERENCES Bookings (BookingID)
                        ,FlightID INT FOREIGN KEY REFERENCES Flights (FlightID)
                        ,seatNum VARCHAR (7)
                        ,seatClass VARCHAR (9)
                        ,ticketFare FLOAT
);


-- Insert Statements
-- My data was generated using an LLM under the required criteria

INSERT INTO Airport
VALUES
(1, 'TLH', 'Tallahassee', 'FL', 'United States', 'UTC-5'),
(2, 'EYW', 'Key West', 'FL', 'United States', 'UTC-5'),
(3, 'TPA', 'Tampa', 'FL', 'United States', 'UTC-5'),
(4, 'MIA', 'Miami', 'FL', 'United States', 'UTC-5'),
(5, 'JFK', 'New York', 'NY', 'United States', 'UTC-5');

INSERT INTO Aircraft
VALUES
(1, 'ERJ-145', 'Embraer', 50),
(2, 'ERJ-175', 'Embraer', 80),
(3, 'ERJ-175', 'Embraer', 80);

INSERT INTO LoyaltyProgram (LoyaltyID, proType, monthPrice, description) VALUES
(1,'Stand',0,'Standard loyalty tier'),
(2,'Gold',29.99,'Gold tier benefits'),
(3,'Plat',59.99,'Platinum tier benefits');

INSERT INTO Customers (CustomerID, firstName, lastName, gender, email, phoneNum, countryCode, dob) VALUES
(1,'Alex','Turner','M','alex.turner@email.com','850123456','US','1990-05-12'),
(2,'Maria','Lopez','F','maria.lopez@email.com','786555981','US','1987-11-02'),
(3,'James','Reed','M','jreed@email.com','305224982','US','1995-01-22'),
(4,'Ava','Mitchell','F','ava.m@email.com','321998211','US','1998-09-14'),
(5,'Liam','Carter','M','liam.c@email.com','904335120','US','1985-03-08'),
(6,'Zara','Nguyen','F','z.nguyen@email.com','407672888','US','1999-06-19'),
(7,'Evan','Brooks','M','ebrooks@email.com','850912233','US','1992-08-03'),
(8,'Chloe','Daniels','F','chloe.d@email.com','305110993','US','1991-02-11'),
(9,'Henry','Watson','M','hwatson@email.com','727443908','US','1989-12-05'),
(10,'Sofia','Ramirez','F','sofia.r@email.com','813552441','US','1996-07-23'),
(11,'Leo','Foster','M','leo.f@email.com','813492883','US','1997-01-17'),
(12,'Grace','Winter','F','grace.w@email.com','904448223','US','1994-04-09'),
(13,'Noah','Price','M','nprice@email.com','850567444','US','1993-06-12'),
(14,'Isabella','Lane','F','ilane@email.com','786229321','US','1990-10-30'),
(15,'Mason','Kelly','M','mk@email.com','305567981','US','1988-02-14'),
(16,'Ella','Harmon','F','ella.h@email.com','321550009','US','1992-03-19'),
(17,'Jacob','Morris','M','jmorris@email.com','407882113','US','1995-11-08'),
(18,'Scarlett','Green','F','sgreen@email.com','727993100','US','1998-12-01'),
(19,'Benjamin','Holt','M','ben.h@email.com','904445211','US','1991-08-07'),
(20,'Harper','Evans','F','harper.e@email.com','813551009','US','1997-09-22'),
(21,'Ethan','Cole','M','ethan.c@email.com','850991221','US','1996-02-18'),
(22,'Lily','Bishop','F','lily.b@email.com','786991233','US','1999-04-20'),
(23,'Owen','Knight','M','oknight@email.com','305839201','US','1987-06-29'),
(24,'Mila','Santos','F','msantos@email.com','321884113','US','1993-12-15'),
(25,'Wyatt','Ford','M','wford@email.com','407224112','US','1998-01-07'),
(26,'Aria','Lopez','F','aria.lopez@email.com','727119882','US','1995-05-05'),
(27,'Jack','Stevens','M','jstevens@email.com','904882311','US','1992-09-21'),
(28,'Camila','Vega','F','camila.v@email.com','813221881','US','1991-11-11'),
(29,'Daniel','Young','M','dyoung@email.com','850772993','US','1994-03-03'),
(30,'Nora','Hayes','F','nora.h@email.com','786440993','US','1996-07-30'),
(31,'Brian','Matthews','M','brian.m@email.com','727991234','US','1989-02-14'),
(32,'Tara','Houston','F','tara.h@email.com','813550991','US','1994-08-22'),
(33,'Jordan','Pierce','M','j.pierce@email.com','305882441','US','1991-11-03'),
(34,'Natalie','Kim','F','nkim@email.com','850221339','US','1997-05-12'),
(35,'Patrick','Wells','M','pwells@email.com','904552901','US','1990-09-29'),
(36,'Riley','Shepard','F','riley.s@email.com','786441298','US','1996-04-30'),
(37,'Colin','Baxter','M','colin.b@email.com','321884557','US','1993-06-17'),
(38,'Jasmine','Holt','F','jholt@email.com','407992331','US','1995-12-08'),
(39,'Trevor','Knight','M','trev.k@email.com','727441900','US','1988-07-21'),
(40,'Kara','Vasquez','F','kara.v@email.com','813330982','US','1999-02-05');

INSERT INTO LoyaltyMember (CustomerID, LoyaltyID, startDate, endDate) VALUES
(1,1,'2022-01-01',NULL),
(2,2,'2021-06-01',NULL),
(3,1,'2023-01-01',NULL),
(4,3,'2023-05-10',NULL),
(5,1,'2020-04-12','2023-10-01'),
(6,2,'2022-08-01',NULL),
(7,1,'2022-02-02',NULL),
(8,3,'2024-01-01',NULL),
(9,1,'2019-06-01','2023-01-01'),
(10,2,'2020-03-01',NULL),
(11,1,'2023-04-01',NULL),
(12,3,'2022-11-20',NULL),
(13,1,'2021-01-01',NULL),
(14,2,'2020-07-07','2022-12-20'),
(15,3,'2023-02-14',NULL),
(16,1,'2021-03-03',NULL),
(17,1,'2020-05-05',NULL),
(18,2,'2021-02-18',NULL),
(19,2,'2022-12-12',NULL),
(20,3,'2023-09-09',NULL),
(21,1,'2020-08-08',NULL),
(22,2,'2022-02-02',NULL),
(23,1,'2018-01-01','2021-01-01'),
(24,3,'2022-06-06',NULL),
(25,1,'2023-04-04',NULL),
(26,2,'2024-01-01',NULL),
(27,1,'2021-10-10',NULL),
(28,3,'2020-12-12',NULL),
(29,2,'2023-03-03',NULL),
(30,1,'2019-09-09',NULL);

INSERT INTO Employee (EmpID, firstName, lastName, currentRole, status, currentRoleStart) VALUES
(1,'John','Reeves','Pilot','Active','2022-01-10'),
(2,'Sarah','Lopez','Pilot','Active','2021-06-01'),
(3,'Kevin','Miles','FlightAttendant','Active','2023-02-12'),
(4,'Lisa','Grant','FlightAttendant','OnLeave','2022-11-20'),
(5,'Mark','Daniels','GateAgent','Active','2020-03-15'),
(6,'Olivia','Chen','GateAgent','Term','2021-04-03'),
(7,'Derek','Hughes','Dispatcher','Active','2022-07-19'),
(8,'Emily','Carter','Dispatcher','Active','2023-04-22'),
(9,'Sam','Becker','Mechanic','Active','2020-12-01'),
(10,'Nina','Rodriguez','Mechanic','OnLeave','2024-01-15'),
(11,'Brett','Holloway','Pilot','Active','2023-06-10'),
(12,'Ava','Simmons','FlightAttendant','Active','2021-08-08'),
(13,'Marcus','Blake','GateAgent','Active','2022-03-03'),
(14,'Jenna','Parker','Dispatcher','Active','2021-12-12'),
(15,'Caleb','Stone','Mechanic','Term','2020-05-05'),
(16,'Eli','Walters','Pilot','Active','2024-01-01'),
(17,'Tina','Owens','FlightAttendant','Active','2023-09-10'),
(18,'George','King','GateAgent','Active','2022-06-01'),
(19,'Holly','West','Dispatcher','Active','2023-03-15'),
(20,'Aaron','Sanders','Mechanic','Active','2021-05-22'),
(21,'Vera','Kingston','Pilot','Active','2022-05-01'),
(22,'Caleb','Ross','Pilot','Active','2021-09-01'),
(23,'Mia','Bryant','FlightAttendant','Active','2023-01-01'),
(24,'Omar','Diaz','Dispatcher','Active','2022-04-01'),
(25,'Wendy','Hart','GateAgent','Active','2023-06-06'),
(26,'Ivy','Turner','Mechanic','OnLeave','2022-02-15'),
(27,'Travis','Cole','Pilot','Active','2023-10-10'),
(28,'Naomi','Bennett','FlightAttendant','Active','2024-01-01'),
(29,'Julian','Frost','Dispatcher','Active','2023-08-08'),
(30,'Kelly','Bates','Mechanic','Active','2021-03-03');

INSERT INTO EmpHist (EmpHistID, EmpID, periodStart, periodEnd, wage, periodRole) VALUES
(1,1,'2020-01-01','2022-01-10',75000,'Pilot'),
(2,2,'2019-05-01','2021-06-01',82000,'Pilot'),
(3,3,'2021-01-01','2023-02-12',45000,'FlightAttendant'),
(4,4,'2020-03-05','2022-11-20',43000,'FlightAttendant'),
(5,5,'2018-07-01','2020-03-15',39000,'GateAgent'),
(6,7,'2019-06-01','2022-07-19',54000,'Dispatcher'),
(7,8,'2020-08-15','2023-04-22',56000,'Dispatcher'),
(8,9,'2018-09-09','2020-12-01',60000,'Mechanic'),
(9,10,'2019-03-14','2024-01-15',61000,'Mechanic'),
(10,11,'2021-01-01','2023-06-10',76000,'Pilot'),
(11,12,'2019-12-01','2021-08-08',46000,'FlightAttendant'),
(12,13,'2020-01-01','2022-03-03',38000,'GateAgent'),
(13,14,'2019-04-01','2021-12-12',55000,'Dispatcher'),
(14,15,'2018-05-01','2020-05-05',59000,'Mechanic'),
(15,16,'2020-01-01','2024-01-01',77000,'Pilot'),
(16,17,'2021-01-01','2023-09-10',47000,'FlightAttendant'),
(17,18,'2020-06-01','2022-06-01',40000,'GateAgent'),
(18,19,'2021-02-01','2023-03-15',56000,'Dispatcher'),
(19,20,'2019-04-01','2021-05-22',60500,'Mechanic'),
(20,21,'2020-05-05','2022-05-01',77500,'Pilot'),
(21,22,'2019-09-01','2021-09-01',79000,'Pilot'),
(22,23,'2021-01-01','2023-01-01',45500,'FlightAttendant'),
(23,24,'2020-01-01','2022-04-01',54500,'Dispatcher'),
(24,25,'2021-03-03','2023-06-06',39500,'GateAgent'),
(25,26,'2020-02-15','2022-02-15',60000,'Mechanic'),
(26,27,'2021-10-10','2023-10-10',78000,'Pilot'),
(27,28,'2022-01-01','2024-01-01',46500,'FlightAttendant'),
(28,29,'2021-08-08','2023-08-08',55000,'Dispatcher'),
(29,30,'2019-03-03','2021-03-03',60500,'Mechanic'),
(30,5,'2020-03-15','2022-12-12',40000,'GateAgent');

INSERT INTO Flights (FlightID, origin, destination, airline, departure, arrival, duration, distance) VALUES
(1,1,2,'FlipFlop Air','2024-01-01 06:00','2024-01-01 07:15',1.25,250),
(2,1,3,'FlipFlop Air','2024-01-01 09:00','2024-01-01 10:05',1.08,230),
(3,1,4,'FlipFlop Air','2024-01-01 13:00','2024-01-01 14:25',1.42,270),
(4,1,5,'FlipFlop Air','2024-01-02 07:00','2024-01-02 09:45',2.75,850),
(5,2,1,'FlipFlop Air','2024-01-02 12:00','2024-01-02 13:20',1.33,250),
(6,3,1,'FlipFlop Air','2024-01-02 15:00','2024-01-02 16:10',1.17,230),
(7,4,1,'FlipFlop Air','2024-01-03 08:00','2024-01-03 09:20',1.33,270),
(8,5,1,'FlipFlop Air','2024-01-03 14:00','2024-01-03 16:40',2.67,850),
(9,3,4,'FlipFlop Air','2024-01-04 10:00','2024-01-04 11:10',1.17,220),
(10,4,3,'FlipFlop Air','2024-01-04 16:00','2024-01-04 17:10',1.17,220),
(11,2,4,'FlipFlop Air','2024-01-05 07:00','2024-01-05 08:35',1.58,300),
(12,4,2,'FlipFlop Air','2024-01-05 18:00','2024-01-05 19:35',1.58,300),
(13,5,3,'FlipFlop Air','2024-01-06 09:00','2024-01-06 11:45',2.75,900),
(14,3,5,'FlipFlop Air','2024-01-06 14:00','2024-01-06 16:45',2.75,900),
(15,2,3,'FlipFlop Air','2024-01-07 11:00','2024-01-07 12:10',1.17,230),
(16,3,2,'FlipFlop Air','2024-01-07 15:00','2024-01-07 16:10',1.17,230),
(17,5,4,'FlipFlop Air','2024-01-08 08:00','2024-01-08 10:55',2.92,980),
(18,4,5,'FlipFlop Air','2024-01-08 13:00','2024-01-08 15:55',2.92,980),
(19,1,2,'FlipFlop Air','2024-01-09 06:00','2024-01-09 07:20',1.33,250),
(20,2,1,'FlipFlop Air','2024-01-09 10:00','2024-01-09 11:20',1.33,250),
(21,1,3,'FlipFlop Air','2024-01-10 12:00','2024-01-10 13:15',1.25,230),
(22,3,1,'FlipFlop Air','2024-01-10 16:00','2024-01-10 17:15',1.25,230),
(23,4,1,'FlipFlop Air','2024-01-11 08:00','2024-01-11 09:40',1.67,270),
(24,1,4,'FlipFlop Air','2024-01-11 12:00','2024-01-11 13:40',1.67,270),
(25,5,1,'FlipFlop Air','2024-01-12 09:00','2024-01-12 11:45',2.75,850),
(26,1,5,'FlipFlop Air','2024-01-12 14:00','2024-01-12 16:45',2.75,850),
(27,3,4,'FlipFlop Air','2024-01-13 10:00','2024-01-13 11:05',1.08,220),
(28,4,3,'FlipFlop Air','2024-01-13 15:00','2024-01-13 16:05',1.08,220),
(29,2,5,'FlipFlop Air','2024-01-14 06:00','2024-01-14 08:40',2.67,800),
(30,5,2,'FlipFlop Air','2024-01-14 13:00','2024-01-14 15:40',2.67,800);

INSERT INTO Operations (OperationID, FlightID, AircraftID, status, gate, crewNum) VALUES
(1,1,1,'On-Time','A1',4),
(2,2,1,'On-Time','A2',4),
(3,3,1,'Delayed','A3',5),
(4,4,2,'On-Time','B1',5),
(5,5,1,'Cancelled','A1',4),
(6,6,2,'On-Time','B2',5),
(7,7,2,'Delayed','B3',5),
(8,8,3,'On-Time','C1',6),
(9,9,1,'On-Time','A2',4),
(10,10,1,'On-Time','A3',4),
(11,11,2,'On-Time','B1',5),
(12,12,2,'Delayed','B2',5),
(13,13,3,'On-Time','C1',6),
(14,14,3,'On-Time','C2',6),
(15,15,1,'On-Time','A1',4),
(16,16,1,'On-Time','A2',4),
(17,17,3,'Delayed','C3',6),
(18,18,3,'On-Time','C1',6),
(19,19,1,'On-Time','A2',4),
(20,20,1,'On-Time','A3',4),
(21,21,1,'On-Time','A1',4),
(22,22,1,'On-Time','A2',4),
(23,23,2,'Delayed','B1',5),
(24,24,2,'On-Time','B2',5),
(25,25,3,'On-Time','C1',6),
(26,26,3,'On-Time','C2',6),
(27,27,1,'On-Time','A3',4),
(28,28,1,'On-Time','A2',4),
(29,29,2,'Delayed','B3',5),
(30,30,3,'On-Time','C3',6);

INSERT INTO Maintenance (MaintenanceID, AircraftID, eventType, reportedAt, completedAt, grounded, notes) VALUES
(1,1,'Engine Check','2024-01-02 06:00','2024-01-02 09:00',FALSE,'Routine'),
(2,2,'Hydraulic Inspection','2024-01-03 10:00','2024-01-03 13:00',FALSE,'OK'),
(3,3,'Avionics Update','2024-01-04 08:00','2024-01-04 12:00',FALSE,'Software patched'),
(4,1,'Landing Gear Test','2024-01-05 14:00','2024-01-05 19:00',TRUE,'Gear vibration'),
(5,2,'Wheel Replacement','2024-01-06 09:00','2024-01-06 11:00',FALSE,'Normal wear'),
(6,3,'Cabin Pressure Test','2024-01-07 15:00','2024-01-07 18:00',FALSE,'Passed'),
(7,1,'Fuel Pump Check','2024-01-08 06:00','2024-01-08 07:00',FALSE,'Routine'),
(8,2,'Emergency System Reset','2024-01-09 12:00','2024-01-09 13:30',FALSE,'Reset Complete'),
(9,3,'Brake Pad Change','2024-01-10 08:00','2024-01-10 10:00',FALSE,'Pads replaced'),
(10,1,'Wing Inspection','2024-01-11 11:00','2024-01-11 16:00',TRUE,'Minor cracks'),
(11,2,'Engine Overhaul','2024-01-12 06:00','2024-01-12 20:00',TRUE,'Major service'),
(12,3,'Software Cal','2024-01-13 09:00','2024-01-13 17:00',FALSE,'Calibrated'),
(13,1,'Cabin Heater Fix','2024-01-14 07:00','2024-01-14 08:30',FALSE,'Issue fixed'),
(14,2,'Valve Leak Repair','2024-01-15 12:00','2024-01-15 15:00',FALSE,'Leak resolved'),
(15,3,'Window Seal Check','2024-01-16 10:00','2024-01-16 12:00',FALSE,'All good'),
(16,1,'Electrical Check','2024-01-17 07:00','2024-01-17 08:30',FALSE,'Routine'),
(17,2,'Battery Replacement','2024-01-18 11:00','2024-01-18 12:30',FALSE,'New installed'),
(18,3,'Ice Sensor Fix','2024-01-19 06:00','2024-01-19 09:00',FALSE,'Replaced'),
(19,1,'Panel Replacement','2024-01-20 14:00','2024-01-20 16:00',FALSE,'Cosmetic'),
(20,2,'Seat Rail Fix','2024-01-21 08:00','2024-01-21 09:30',FALSE,'Fixed'),
(21,3,'Wifi System Update','2024-01-22 10:00','2024-01-22 13:00',FALSE,'Updated'),
(22,1,'Oil Pressure Test','2024-01-23 07:00','2024-01-23 08:00',FALSE,'Good'),
(23,2,'Door Seal Check','2024-01-24 15:00','2024-01-24 16:00',FALSE,'All sealed'),
(24,3,'Light Replacement','2024-01-25 12:00','2024-01-25 12:45',FALSE,'Bulb replaced'),
(25,1,'Compressor Fix','2024-01-26 09:00','2024-01-26 13:00',TRUE,'Repair completed'),
(26,2,'Elevator Trim Repair','2024-01-27 06:00','2024-01-27 10:00',FALSE,'Repaired'),
(27,3,'Gearbox Adjustment','2024-01-28 10:00','2024-01-28 15:00',FALSE,'Adjusted'),
(28,1,'Cabin Repaint','2024-01-29 13:00','2024-01-29 18:00',FALSE,'Repainted'),
(29,2,'Engine Flush','2024-01-30 05:00','2024-01-30 09:00',FALSE,'Clean'),
(30,3,'Radar Test','2024-01-31 09:00','2024-01-31 11:00',FALSE,'Passed');

INSERT INTO Bookings (BookingID, CustomerID, EmpID, bookingDate, totalFare, milesEarned) VALUES
(1,1,5,'2024-01-01 08:00',250,250),
(2,2,5,'2024-01-01 09:00',300,280),
(3,3,13,'2024-01-01 10:00',225,230),
(4,4,13,'2024-01-02 11:00',550,850),
(5,5,5,'2024-01-02 12:00',250,250),
(6,6,18,'2024-01-03 08:00',230,230),
(7,7,18,'2024-01-03 09:00',270,270),
(8,8,5,'2024-01-03 12:00',850,850),
(9,9,25,'2024-01-04 07:00',220,220),
(10,10,25,'2024-01-04 15:00',300,300),
(11,11,13,'2024-01-05 12:00',300,300),
(12,12,18,'2024-01-05 18:00',300,300),
(13,13,18,'2024-01-06 09:00',900,900),
(14,14,25,'2024-01-06 13:00',900,900),
(15,15,5,'2024-07-07 10:00',230,230),
(16,16,25,'2024-07-07 15:00',230,230),
(17,17,13,'2024-07-08 08:00',980,980),
(18,18,18,'2024-07-08 12:00',980,980),
(19,19,25,'2024-07-09 06:00',250,250),
(20,20,13,'2024-01-09 10:00',250,250),
(21,21,18,'2024-01-10 12:00',230,230),
(22,22,25,'2024-01-10 16:00',230,230),
(23,23,13,'2024-01-11 08:00',270,270),
(24,24,25,'2024-01-11 12:00',270,270),
(25,25,18,'2024-01-12 09:00',850,850),
(26,26,13,'2024-01-12 13:00',850,850),
(27,27,25,'2024-01-13 10:00',220,220),
(28,28,5,'2024-01-13 15:00',220,220),
(29,29,13,'2024-01-14 06:00',800,800),
(30,30,18,'2024-01-14 13:00',800,800),
(31,31,5,'2024-01-15 09:00',275,250),
(32,32,13,'2024-01-15 11:00',300,230),
(33,33,18,'2024-01-16 08:00',225,220),
(34,34,25,'2024-01-16 13:00',540,850),
(35,35,12,'2024-01-17 07:00',260,250),
(36,36,7,'2024-01-17 15:00',310,300),
(37,37,21,'2024-01-18 10:00',900,900),
(38,38,27,'2024-01-18 14:00',455,430),
(39,39,14,'2024-01-19 06:00',840,800),
(40,40,17,'2024-01-19 16:00',235,220),
(41, 1, 13, '2024-01-20 09:00', 230, 230),
(42, 1, 5,  '2024-01-22 14:30', 250, 250),
(43, 4, 18, '2024-01-20 11:00', 540, 540),
(44, 4, 25, '2024-01-25 16:10', 270, 270),
(45, 7, 21, '2024-01-23 07:30', 300, 300),
(46, 7, 12, '2024-01-26 19:45', 225, 225),
(47, 10, 5, '2024-01-24 10:20', 220, 220),
(48, 10, 13, '2024-01-28 12:15', 300, 300),
(49, 12, 18, '2024-01-21 08:05', 275, 275),
(50, 12, 25, '2024-01-27 13:40', 540, 540),
(51, 18, 17, '2024-01-22 09:45', 980, 980),
(52, 18, 7,  '2024-01-29 15:50', 455, 430),
(53, 22, 13, '2024-01-23 12:00', 230, 230),
(54, 22, 25, '2024-01-28 18:30', 270, 270),
(55, 27, 5,  '2024-01-20 11:55', 220, 220);

INSERT INTO Tickets (TicketID, BookingID, FlightID, seatNum, seatClass, ticketFare) VALUES
(1,1,1,'12A','Economy',250),
(2,2,2,'14C','Economy',300),
(3,3,3,'10D','Economy',225),
(4,4,4,'2A','Business',550),
(5,5,5,'11F','Economy',250),
(6,6,6,'18B','Economy',230),
(7,7,7,'19C','Economy',270),
(8,8,8,'1A','First',850),
(9,9,9,'15A','Economy',220),
(10,10,10,'16F','Economy',300),
(11,11,11,'13C','Economy',300),
(12,12,12,'14D','Economy',300),
(13,13,13,'1C','First',900),
(14,14,14,'1D','First',900),
(15,15,15,'22E','Economy',230),
(16,16,16,'23F','Economy',230),
(17,17,17,'4A','Business',980),
(18,18,18,'5C','Business',980),
(19,19,19,'12F','Economy',250),
(20,20,20,'13A','Economy',250),
(21,21,21,'17D','Economy',230),
(22,22,22,'18C','Economy',230),
(23,23,23,'21A','Economy',270),
(24,24,24,'20D','Economy',270),
(25,25,25,'3A','Business',850),
(26,26,26,'3B','Business',850),
(27,27,27,'11E','Economy',220),
(28,28,28,'12B','Economy',220),
(29,29,29,'6A','Business',800),
(30,30,30,'7C','Business',800),
(31, 41, 15, '14A', 'Economy', 230),
(32, 42, 22, '19C', 'Economy', 250),
(33, 43, 26, '2C',  'Business', 540),
(34, 44,  3, '11D', 'Economy', 270),
(35, 45, 12, '17F', 'Economy', 300),
(36, 46, 29, '20A', 'Economy', 225),
(37, 47, 10, '9B',  'Economy', 220),
(38, 48,  9, '10F', 'Economy', 300),
(39, 49, 16, '23D', 'Economy', 275),
(40, 50, 13, '1B',  'First', 540),
(41, 51, 18, '4A',  'Business', 980),
(42, 52, 11, '6C',  'Economy', 455),
(43, 53, 21, '15E', 'Economy', 230),
(44, 54, 23, '19B', 'Economy', 270),
(45, 55, 27, '12F', 'Economy', 220);

INSERT INTO FlightCrewAssignment (FlightCrewAssignID, FlightID, EmpID, duty, reportTime, releaseTime) VALUES
(1,1,1,'Captain','2024-01-01 04:30','2024-01-01 08:00'),
(2,1,3,'FA','2024-01-01 04:40','2024-01-01 08:00'),
(3,2,2,'Captain','2024-01-01 07:30','2024-01-01 11:00'),
(4,2,12,'FA','2024-01-01 07:45','2024-01-01 11:00'),
(5,3,1,'Captain','2024-01-01 11:30','2024-01-01 15:00'),
(6,3,3,'FA','2024-01-01 11:45','2024-01-01 15:00'),
(7,4,2,'Captain','2024-01-02 05:30','2024-01-02 10:30'),
(8,4,17,'FA','2024-01-02 05:45','2024-01-02 10:30'),
(9,5,1,'Captain','2024-01-02 10:30','2024-01-02 14:00'),
(10,5,12,'FA','2024-01-02 10:45','2024-01-02 14:00'),
(11,6,2,'Captain','2024-01-02 13:00','2024-01-02 17:00'),
(12,6,23,'FA','2024-01-02 13:15','2024-01-02 17:00'),
(13,7,11,'Captain','2024-01-03 06:00','2024-01-03 10:00'),
(14,7,28,'FA','2024-01-03 06:15','2024-01-03 10:00'),
(15,8,27,'Captain','2024-01-03 12:00','2024-01-03 18:00'),
(16,8,17,'FA','2024-01-03 12:20','2024-01-03 18:00'),
(17,9,21,'Captain','2024-01-04 08:00','2024-01-04 12:00'),
(18,9,23,'FA','2024-01-04 08:15','2024-01-04 12:00'),
(19,10,22,'Captain','2024-01-04 14:00','2024-01-04 18:00'),
(20,10,3,'FA','2024-01-04 14:20','2024-01-04 18:00'),
(21,11,16,'Captain','2024-01-05 05:45','2024-01-05 10:00'),
(22,11,28,'FA','2024-01-05 06:00','2024-01-05 10:00'),
(23,12,27,'Captain','2024-01-05 16:00','2024-01-05 20:00'),
(24,12,12,'FA','2024-01-05 16:10','2024-01-05 20:00'),
(25,13,22,'Captain','2024-01-06 07:00','2024-01-06 12:00'),
(26,13,17,'FA','2024-01-06 07:20','2024-01-06 12:00'),
(27,14,1,'Captain','2024-01-06 12:00','2024-01-06 17:00'),
(28,14,23,'FA','2024-01-06 12:15','2024-01-06 17:00'),
(29,15,21,'Captain','2024-01-07 08:00','2024-01-07 11:00'),
(30,15,28,'FA','2024-01-07 08:10','2024-01-07 11:00');