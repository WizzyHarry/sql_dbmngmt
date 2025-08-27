SET DEFINE OFF -- & symbol

-- create Sequence seq_cus_id, starts with 1 incriments by 1
DROP SEQUENCE seq_cus_id;
CREATE SEQUENCE seq_us_id
start with 1
increment by 1
minvalue 1
maxvalue 10000;


-- customer table
DROP TABLE customer CASCADE CONSTRAINTS PURGE;
CREATE TABLE customer
(
    cus_id      number(3,0) not null,
    cus_fname   varchar2(15) not null,
    cus_lname   varchar2(30) not null,
    cus_street  varchar2(30) not null,
    cus_city    varchar2(30) not null,
    cus_state   char(2) not null,
    cus_zip     number(9) not null,
    cus_phone   number(10) not null,
    cus_email   varchar2(100),
    cus_balance number(7,2),
    cus_notes   varchar2(255),
    CONSTRAINT pk_customer PRIMARY KEY(cus_id)
);

DROP SEQUENCE seq_com_id;
Create sequence seq_com_id
start with 1
increment by 1
minvalue 1
maxvalue 10000;


-- commodity table
DROP TABLE commodity CASCADE CONSTRAINTS PURGE;
CREATE TABLE commodity
(
    com_id      number not null,
    com_name    varchar2(20),
    com_price   NUMBER(8,2) NOT NULL,
    cus_notes   varchar2(255),
    CONSTRAINT pk_commodity PRIMARY KEY(com_id),
    CONSTRAINT uq_com_name UNIQUE(com_name)
);


-- sequence order id
DROP SEQUENCE seq_ord_id;
Create sequence seq_ord_id
start with 1
increment by 1
minvalue 1
maxvalue 10000;


-- "order" table
DROP TABLE "order" CASCADE CONSTRAINTS PURGE;
CREATE TABLE "order"
(
    ord_id      number(4,0) not null,
    cus_id      number,
    com_id      number,
    ord_num_units  number(5,0) NOT NULL,
    ord_total_cost number(8,2) NOT NULL,
    ord_notes   varchar2(255),
    CONSTRAINT pk_order PRIMARY KEY(ord_id),
    CONSTRAINT fk_order_customer
    FOREIGN KEY (cus_id)
    REFERENCES customer(cus_id)
    CONSTRAINT fk_order_commodity
    FOREIGN KEY (com_id)
    REFERENCES commodity(com_id),
    CONSTRAINT check_unit CHECK(ord_num_units > 0),
    CONSTRAINT check_total CHECK(ord_total_cost > 0)
); 


-- customer inserts
INSERT INTO customer VALUES (seq_cus_id.nextval,'Bev','Davis','664 Main St','Detriot','MI',48252,8574630985,'bevdav@aol.com',11500.99,'recently moved');
INSERT INTO customer VALUES (seq_cus_id.nextval,'Jack','Jill','23 TinTurn Ln','Tampa','FL',20374,8394569334,'jackandjill@gmail.com',830.00,NULL);
INSERT INTO customer VALUES (seq_cus_id.nextval,'Brian','Donor','122 Turny St','Leon','FL',12434,2395623244,'bdonor@yahoo.com',1200.83,NULL);
INSERT INTO customer VALUES (seq_cus_id.nextval,'Sarah','Baker','500 Bakers Ave','Boardwalk','NJ',34739,9574639593,'sarahsbakery@outlook.net',8100.00,'store');
INSERT INTO customer VALUES (seq_cus_id.nextval,'Adam','Mark','2282 Invin Way','Tampa','FL',34252,2385642343,'newonamztmmrow@gmail.com',996.01,NULL);
commit;


-- commodity inserts
INSERT INTO commodity VALUES (seq_com_id.nextval, 'DVD & Player',109.00,NULL);
INSERT INTO commodity VALUES (seq_com_id.nextval, 'Cereal',3.00,'sugar free');
INSERT INTO commodity VALUES (seq_com_id.nextval, 'Scrabble',29.00,'original');
INSERT INTO commodity VALUES (seq_com_id.nextval, 'Licorice',1.89,NULL);
INSERT INTO commodity VALUES (seq_com_id.nextval, 'Tums',2.45,'antacid');
commit;


-- order insert values
INSERT INTO "order" VALUES (seq_ord_id.nextval, 1, 2, 50, 200, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 2, 3, 30, 100, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 3, 1, 6, 654, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 5, 4, 24, 972, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 3, 5, 7, 300, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 1, 2, 5, 15, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 2, 3, 40, 57, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 3, 1, 4, 300, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 5, 4, 14, 770, NULL);
INSERT INTO "order" VALUES (seq_ord_id.nextval, 3, 5, 15, 883, NULL);
commit;


-- select statements
select * from customer;
select * from commodity;
select * from "order";