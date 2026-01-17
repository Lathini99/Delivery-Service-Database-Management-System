-- drop schema Delivery_Service_System;

create database Delivery_Service_System;
use  Delivery_Service_System;

-- CUSTOMER TABLE
create table CUSTOMER (
	Customer_ID varchar(10) ,
    EMail varchar(25),
    City varchar(10),
    Street varchar(10),
    Zipcode varchar(25) ,
    First_Name varchar(20) not null,
    Last_Name varchar(20) not null,
    primary key(Customer_ID)
);
select *from CUSTOMER;
show create table CUSTOMER;

-- SHOP TABLE
create table SHOP (
	Shop_ID varchar(10),
    Shop_Name varchar(50),
    Email varchar(30),
    City varchar(20),
    Street varchar(20),
    Zipcode varchar(15),
    primary key (Shop_ID)
);
select *from SHOP;
show create table SHOP;



-- PAYMENT TABLE
create table PAYMENT (
	Payment_ID varchar(10),
    Payment_Method varchar(50),
    Payment_Date date not null,
    Total_Amount double not null,
    Customer_ID varchar(10),
    primary key(Payment_ID),
    constraint fkCusID foreign key (Customer_ID) references customer(Customer_ID) on delete cascade on update cascade
);

select *from PAYMENT;
show create table PAYMENT;




-- Customer Contact Number TABLE
create table CUS_CONTACTNO(
	
    Customer_ID varchar(10),
    Contact_No varchar (20) not null,
    primary key (Customer_ID, Contact_No),
    constraint fk1 foreign key(Customer_ID) references CUSTOMER(Customer_ID) on delete cascade on update cascade
);

select *from CUS_CONTACTNO;
show create table CUS_CONTACTNO;


-- CUSTOMER_REVIEW  DELIVERY_DRIVER DRIVER_CONTACTNO SHOP_CONTACTNO

-- CUSTOMER_REVIEW TABLE
create table CUSTOMER_REVIEW(
	Review_No int not null,
    Review_Date date not null,
    Rate char,
    Review_Content varchar(25),
    Cus_ID varchar(10),
    primary key(Cus_ID, Review_No),
    constraint fk2 foreign key(Cus_ID) references CUSTOMER(Customer_ID) on delete cascade on update cascade
);
select *from CUSTOMER_REVIEW;
show create table CUSTOMER_REVIEW;






-- DELIVERY DRIVER
create table DELIVERY_DRIVER(
	Driver_ID varchar(10),
    Driver_First_Name varchar(25) not null,
     Driver_Last_Name varchar(25) not null,
    Vehicle_Number varchar(15),
    primary key(Driver_ID)
);
select *from DELIVERY_DRIVER;
show create table DELIVERY_DRIVER;


-- DELIVERY DRIVER Contact Number Table
create table DRIVER_CONTACTNO(
	Driver_ContactNo varchar(20) not null,
    Driver_ID varchar(10),
    primary key (Driver_ID, Driver_ContactNo),
    constraint fk3 foreign key(Driver_ID) references DELIVERY_DRIVER(Driver_ID) on delete cascade on update cascade
);
select *from DRIVER_CONTACTNO;
show create table DRIVER_CONTACTNO;





-- SHOP Contact Number Table
create table SHOP_CONTACTNO(
	
	Shop_ID varchar(10),
    Shop_ContactNo varchar(20) not null,
    primary key (Shop_ID, Shop_ContactNo),
    constraint fk4 foreign key(Shop_ID) references Shop(Shop_ID) on delete cascade on update cascade
);

select *from SHOP_CONTACTNO;
show create table SHOP_CONTACTNO;




-- STAFF TABLE 
create table STAFF(
	Employee_ID varchar(10),
    First_Name varchar(15) not null,
    Last_Name varchar(15) not null,
    EMail varchar(25),
    Empl_Role char(30),
    primary key (Employee_ID)
);
select *from STAFF;
show create table STAFF;




-- STAFF CONTACT NUMBER TABLE 
create table EMPL_CONTACTNO(
	Empl_ContactNo varchar(20) not null,
	Employee_ID varchar(10),
    primary key (Employee_ID, Empl_ContactNo),
    constraint fk6 foreign key(Employee_ID) references STAFF(Employee_ID) on delete cascade on update cascade
   
);
select *from EMPL_CONTACTNO;
show create table EMPL_CONTACTNO;



-- ORDER TABLE
Create table CUS_ORDER (
	Order_ID char(10),
    Delivery_Date date not null,
    Order_Status char(10) not null,
    Total_Amount double default null,
    Deliver_Charges double not null,
    Customer_ID varchar(10),
    Driver_ID varchar(10),
    Shop_ID varchar(10),
    Employee_Id varchar(10),
    primary key(Order_ID),            
    constraint fk8 foreign key(Customer_ID) references Customer(Customer_ID) on delete set null on update cascade,
     constraint fk9 foreign key(Driver_ID) references delivery_driver(Driver_ID) on delete set null on update cascade,
    constraint fk10 foreign key(Shop_ID) references Shop(Shop_ID) on delete set null on update cascade,
    constraint fk11 foreign key(Employee_ID) references staff(Employee_ID) on delete set null on update cascade    
);
select *from CUS_ORDER;
show create table CUS_ORDER;


-- ORDER ITEM TABLE
create table ORDER_ITEM(
	Item_No varchar(25),
    Descrption varchar(25) not null,
    Price double not null,
    Weight double not null,
    Order_ID char(10),
    primary key(Order_ID, Item_No),
	constraint fk5 foreign key(Order_ID) references cus_order(Order_ID) on delete cascade on update cascade
);

select *from ORDER_ITEM;
show create table ORDER_ITEM;
/*     Trigger     */
 /* Trigger */
 DELIMITER //
CREATE TRIGGER update_total_amount1
AFTER update ON ORDER_ITEM
FOR EACH ROW
BEGIN
    DECLARE total_amount_double DOUBLE;
    DECLARE order_i varchar(50);
    -- Calculate the total amount for the order
    SELECT SUM(Price)
    INTO total_amount_double
    FROM ORDER_ITEM
    WHERE Order_ID = NEW.Order_ID;
    set Order_i=NEW.Order_ID;
    -- set total_amount_double= select  sum(price) from order_item group by Order_Id where order_id=order_i;
    -- Add the delivery charges to the total amount
    SET total_amount_double = total_amount_double + (SELECT Deliver_Charges FROM CUS_ORDER WHERE Order_ID = order_i);
    
    -- Update the CUS_ORDER table with the new total amount
    UPDATE CUS_ORDER
    SET Total_Amount = total_amount_double
    WHERE Order_ID = Order_i;
END;
// DELIMITER ;




/*    DATA INSERTION             */

--  for CUSTOMER table
INSERT INTO CUSTOMER (Customer_ID, EMail, City, Street, Zipcode, First_Name, Last_Name)
VALUES
    ('C001', 'gayan12@gmail.com', 'kadawatha', 'Perera Rd', '12345', 'Gayan', 'Jayathilaka'),
    ('C002', 'kasun99@gmail.com', 'kadawahta', '9th Lane', '54321', 'Kasun', 'Vimukthi'),
    ('C003', 'anuaradha456@gmail.com', 'kelaniya', 'Rana Mw', '67890', 'Kamal', 'Anuradha'),
    ('C004', 'danushka78@gmail.com', 'gampha', '1st Lane', '98765', 'Danushka', 'Herath'),
    ('C005', 'ranaganaherath@gmail.com', 'Aluthgama', '2nd Lane', '55555', 'Rangana', 'Hearath'),
    ('C006', 'dayangun@gmail.com', 'Delgoda', 'Street6', 'kalutara', '15789','Kamal' 'Gunathilaka'),
    ('C007', 'amalperera@gmail.com','Nawagmuwa', 'Perera Rd', '4512','Dasun', 'Perera'),
    ('C008', 'nehara@example.com', 'Matara', 'Galle Rd', '20045', 'Tharushi', 'Nehara'),
    ('C009', 'oshan2@example.com', 'Gampaha', 'Matara rd', '54321', 'Oshan', 'Devinda');
    

    
    
    select * from customer;

--  for SHOP table
INSERT INTO SHOP (Shop_ID, Shop_Name, Email, City, Street, Zipcode)
VALUES
    ('S001', 'Thilakawardhana Textile', 'thilakawardhana@gmail.com', 'Kandy', 'Temple Rd', '12345'),
    ('S002', 'Kandy', 'kandy@gmail.com', 'Nugegoda', 'Main Rd', '54321'),
    ('S003', 'Idealz', 'idealzlanka@gmail.com', 'Colombo', 'Demel Rd', '67890'),
    ('S004', 'Kelly Felder', 'kellyfelder@gmail.com', 'Colombo', 'Galle Rd', '98765'),
    ('S005', 'Spring and Summer', 's&summer@gmail.com', 'Panadura', 'Galle Rd', '55555'),
    ('S006', 'Shein', 'shein@gmail.com', 'Califonia', 'Almeda St', '11111'),
	('S007', 'Chenara', 'chenara@gmail.com', 'Kandy', 'Main St', '87000'),
    ('S008', 'ZooPenter Textile', 'Zoopentera@gmail.com', 'Matara', 'Temple Rd', '12385'),
    ('S009', 'Maya Stationary', 'maya@gmail.com', 'Nugegoda', 'Main Rd', '53321');
    
select *from SHOP;

-- Sample data for SHOP_CONTACTNO table
INSERT INTO SHOP_CONTACTNO (Shop_ContactNo, Shop_ID)
VALUES
    ('011-222-1000', 'S001'),
    ('987-000-3210', 'S001'),
    ('555-333-4567', 'S002'),
    ('888-999-8000', 'S003'),
    ('888-900-8001', 'S003'),
    ('041-888-2245', 'S004'),
    ('081-222-3303', 'S005'),
    ('081-888-7777', 'S005'),
    ('045-745-8777', 'S006'),
	('041-224-5999', 'S007'),
    ('011-545-8777', 'S008'),
	('051-224-2999', 'S009');
    
    
    
 select *from SHOP_CONTACTNO;   
 
 
 
-- for PAYMENT table
INSERT INTO PAYMENT (Payment_ID, Payment_Method, Payment_Date, Total_Amount, Customer_ID)
VALUES
    ('P001', 'Credit Card', '2023-09-09', 100.50, 'C001'),
    ('P002', 'PayPal', '2023-09-08', 75.25, 'C002'),
    ('P003', 'Cash', '2023-09-07', 50.00, 'C003'),
    ('P004', 'Credit Card', '2023-09-06', 120.75, 'C004'),
    ('P005', 'PayPal', '2023-09-05', 65.30, 'C005'),
    ('P006', 'Cash', '2023-09-04', 90.20, 'C006'),
    ('P007', 'Credit', '2023-10-04', 90.20, 'C001'),
    ('P008', 'PayPal', '2023-08-04', 90.20, 'C002'),
	('P009', 'Cash', '2023-12-04', 190.20, 'C009'),
    ('P0010', 'PayPal', '2023-08-04', 980.20, 'C008');
   
 select *from PAYMENT;   
 
 
    
-- for CUS_CONTACTNO table
INSERT INTO CUS_CONTACTNO (Customer_ID, Contact_No)
VALUES
    ('C001', '123-456-7890'),
    ('C002', '987-654-3210'),
    ('C003', '555-123-4567'),
    ('C004', '888-999-7777'),
    ('C005', '777-555-3333'),
    ('C006', '444-888-2222'),
    ('C007', '071-224-4927'),
    ('C008', '077-100-4098'),
	('C009', '071-224-4927'),
    ('C001', '123-890-7890'),
    ('C003', '487-454-3210'),
    ('C003', '055-123-4567'),
    ('C007', '788-999-7777'),
    ('C005', '177-555-3333');
    
    
select *from CUS_CONTACTNO; 


   
-- for CUSTOMER_REVIEW table with a 1-5 scale for Rate
INSERT INTO CUSTOMER_REVIEW (Review_No, Review_Date, Rate, Review_Content, Cus_ID)
VALUES
    (1, '2023-09-09', '5', 'Excellent service!', 'C001'),
    (2, '2023-09-08', '4', 'Very good experience.', 'C002'),
    (3, '2023-09-07', '5', 'Highly recommended!', 'C003'),
    (4, '2023-09-06', '3', 'Average service.', 'C004'),
    (5, '2023-09-05', '5', 'Awesome!', 'C005'),
    (6, '2023-03-04', '4', 'Satisfied .', 'C006'),
    (7, '2023-09-16', '3', 'Average service.', 'C004'),
    (8, '2023-03-05', '5', 'Awesome!', 'C002'),
    (9, '2023-01-04', '4', 'Satisfied .', 'C003'),
    (9, '2023-01-05', '3', 'Awesome!', 'C008'),
    (10, '2023-06-04', '4', 'Satisfied .', 'C009');
select *from CUSTOMER_REVIEW;





--  for DELIVERY_DRIVER table
INSERT INTO DELIVERY_DRIVER (Driver_ID, Driver_First_Name, Driver_Last_Name, Vehicle_Number)
VALUES
    ('D001', 'Pasindu', 'Pemsiri', 'ABC123'),
    ('D002', 'Rusith', 'Ranjith', 'XYZ456'),
    ('D003', 'Jeewaka', 'Maduranga', 'DEF789'),
    ('D004', 'Adithya', 'Nandasiri', 'GHI101'),
    ('D005', 'Isuru', 'Krishantha', 'JKL202'),
    ('D006', 'Chamath', 'Medushan', 'MNO303'),
    ('D007', 'Ishan', 'Amarasooriya', 'GE4202'),
    ('D008', 'Yugeeesha', 'Dilshan','BBC02'),
	('D009', 'Chanmini', 'Amaraweera', 'GE4202'),
    ('D0010', 'Oshan', 'Dilshan','BBE02');
    
    
select *from DELIVERY_DRIVER;




-- Sample data for DRIVER_CONTACTNO table
INSERT INTO DRIVER_CONTACTNO (Driver_ContactNo, Driver_ID)
VALUES
    ('123-456-7890', 'D001'),
    ('987-654-3210', 'D002'),
    ('555-123-4567', 'D003'),
    ('888-999-7777', 'D004'),
    ('777-555-3333', 'D005'),
    ('444-888-2222', 'D006'),
    ('111-222-3333', 'D001'),
    ('999-888-7777', 'D002'),
    ('071-223-5872', 'D003'),
    ('075-443-6671', 'D007'),
    ('072-523-9310', 'D008'),
     ('078-443-6671', 'D007'),
    ('072-523-9310', 'D003'), 
    ('075-443-6671', 'D002'),
    ('072-523-9310', 'D009'),
     ('075-143-6671', 'D0010'),
    ('078-523-9310', 'D005');
 select *from DRIVER_CONTACTNO;   
 

 
 
-- for STAFF table
INSERT INTO STAFF (Employee_ID, First_Name, Last_Name, EMail, Empl_Role)
VALUES
    ('E001', 'Chathura', 'Prasad', 'chatura@gmail.com', 'Manager'),
    ('E002', 'Lasith', 'Coorospulle', 'lasith@gmail.com', 'Dispatcher'),
    ('E003', 'Rayan', 'Dilinalka', 'rayan@gmail.com', 'Logistics Coordinator'),
    ('E004', 'Supun', 'Konara', 'supun@gmail.com', 'Accountant'),
    ('E005', 'Nithil', 'Sheshan', 'nithil@gmail.com', 'Human Resources Manager'),
    ('E006', 'Umesh', 'Bawantha', 'umesh@gmail.com', 'Warehouse Worker'),
    ('E007', 'Adeesha', 'Isurinda', 'adeesha@gmail.com', 'Warehouse Worker'),
    ('E008', 'Sai', 'Amirthan', 'sai99@gmail.com', 'Warehouse Worker'),
    ('E009', 'Oshan', 'Isurinda', 'oshan@gmail.com', 'Book Keeper'),
    ('E0010', 'Yasindu', 'Hewage', 'yas99@gmail.com', 'Warehouse Worker');
 select *from STAFF;   
-- for EMPL_CONTACTNO table
INSERT INTO EMPL_CONTACTNO (Empl_ContactNo, Employee_ID)
VALUES
    ('111-222-3333', 'E001'),
    ('444-555-6666', 'E002'),
    ('777-888-9999', 'E003'),
    ('123-456-7890', 'E004'),
    ('987-654-3210', 'E005'),
    ('555-123-4567', 'E006'),
    ('111-999-8888', 'E001'),
    ('555-444-3333', 'E002'),
    ('114-222-3333', 'E007'),
    ('449-555-6666', 'E008'),
    ('756-888-9999', 'E0010'),
    ('123-456-7890', 'E008'),
    ('111-777-6666', 'E009');
 select *from EMPL_CONTACTNO;   
--  for CUS_ORDER table



INSERT INTO CUS_ORDER (Order_ID, Delivery_Date, Order_Status,  Deliver_Charges, Customer_ID, Driver_ID, Shop_ID, Employee_Id)
VALUES
    ('O001', '2023-09-09', 'Pending', 10.00, 'C001', 'D001', 'S001', 'E001'),
    ('O002', '2023-09-08', 'Completed', 8.00, 'C002', 'D002', 'S002', 'E002'),
    ('O003', '2023-09-07', 'Pending', 12.50, 'C003', 'D003', 'S003', 'E003'),
    ('O004', '2023-09-06', 'Completed', 9.75, 'C004', 'D004', 'S004', 'E004'),
    ('O005', '2023-09-05', 'Pending', 7.50, 'C005', 'D005', 'S005', 'E005'),
    ('O006', '2023-09-04', 'Completed', 11.25, 'C006', 'D006', 'S006', 'E006'),
	('O007', '2023-09-03', 'Completed', 6.50, 'C001', 'D009', 'S003', 'E004'),
    ('O008', '2023-09-02', 'Pending', 8.25, 'C002', 'D003', 'S004', 'E005'),
    ('O009', '2023-09-01', 'Completed', 7.00, 'C003', 'D004', 'S005', 'E006'),
    ('O010', '2023-08-31', 'Pending', 9.50, 'C004', 'D005', 'S006', 'E001'),
    ('O011', '2023-08-30', 'Completed', 5.75, 'C005', 'D006', 'S001','E002'),
    ('O012', '2023-09-01', 'Completed', 7.00, 'C005', 'D008', 'S008', 'E008'),
    ('O013', '2023-08-31', 'Pending', 9.50, 'C007', 'D005', 'S006', 'E009'),
    ('O014', '2023-08-30', 'Completed', 5.75, 'C008', 'D006', 'S009','E0010');
select *from CUS_ORDER;    
-- for ORDER_ITEM table
INSERT INTO ORDER_ITEM(Item_No, Descrption, Price, Weight, Order_ID)
VALUES
    ('I001', 'Cotton T-shirt', 15.50, 0.3, 'O001'),
    ('I002', 'Laptop', 799.99, 4.5, 'O003'),
    ('I003', 'Ballpoint Pen', 1.50, 0.02, 'O003'),
    ('I004', 'Jeans', 29.95, 0.8, 'O004'),
    ('I005', 'Smartphone', 499.99, 0.35, 'O001'),
    ('I006', 'Notebook', 3.50, 0.2, 'O006'),
    ('I007', 'Headphones', 39.99, 0.4, 'O006'),
    ('I008', 'Backpack', 49.95, 1.0, 'O008'),
    ('I009', 'Printer', 149.99, 10.0, 'O007'),
    ('I010', 'Dress Shirt', 25.50, 0.4, 'O010'),
    ('I011', 'Tablet', 299.99, 0.7, 'O001'),
    ('I012', 'Water Bottle', 5.95, 0.3, 'O001'),
    ('I013', 'Desk Lamp', 19.95, 0.5, 'O002'),
    ('I014', 'Pencil Set', 2.99, 0.1, 'O002'),
    ('I015', 'Sneakers', 39.95, 0.7, 'O004'),
    ('I016', 'Mouse', 14.99, 0.1, 'O012'),
    ('I017', 'Laptop Bag', 29.95, 1.2, 'O013'),
    ('I018', 'Frock', 14.99, 0.1, 'O010'),
    ('I019', 'Back Pack', 29.95, 1.2, 'O013');
    
       /* update database */
       
-- customer
update customer
set city ='Pugoda' where Customer_ID='C008';

update customer
set Street ='Jaya Mw' where Customer_ID='C009';




-- shop
update shop
set email ='zoop@gmail.com' where (Shop_ID) = ('S008') ;

update shop
set City ='Weliweriya' where (Shop_ID) = ('S009') ;



-- Payment
update payment
set Payment_Date ='2023-06-12' where (Payment_ID) = ('P008') ;

update payment
set Payment_Method='Paypal' where (Payment_ID) = ('P009') ;


-- cus_contactno
  select * from cus_contactno;    

update cus_contactno
set contact_no='0112907864' where (Customer_ID,contact_no) =('C008','0758403761') ;

update cus_contactno
set contact_no='075778899' where (Customer_ID,contact_no) = ('C008', '077-100-4098');

--     Update SHOP_CONTACTNO table


update SHOP_CONTACTNO
set SHOP_CONTACTNO='097-778-3333' where (shop_Id,SHOP_CONTACTNO)=('S009','051-224-2999');


       --     Update CUSTOMER_REVIEW table

update customer_review
set Rate=5 where (Review_no,cus_ID)=('10', 'C009');

update customer_review
set Review_content='Poor' where (Review_no, cus_ID)=('9','C008');

--     Update DELIVERY_DRIVER table

update DELIVERY_DRIVER
set Driver_Last_Name='Dilushi' where Driver_Id='D008';

update DELIVERY_DRIVER
set Driver_first_Name='Neevasha' where Driver_Id='D009';



--     Update DRIVER_CONTACTNO table
select * from DRIVER_CONTACTNO;
update DRIVER_CONTACTNO
set Driver_ContactNo='111-778-3333' where (Driver_Id, Driver_ContactNo)=('072-523-9310', 'D009');

update DRIVER_CONTACTNO
set Driver_ContactNo='051-778-9393' where (Driver_Id, Driver_ContactNo)=('072-523-9310', 'D008');

--     Update STAFF table
UPDATE STAFF SET Empl_Role = 'Dispatcher' WHERE Employee_ID ='E009';
UPDATE STAFF SET EMail = 'yasinduhewa99@gmail.com' WHERE Employee_ID ='E0010';

--     Update EMPL_CONTACTNO table

UPDATE  EMPL_CONTACTNO SET Empl_ContactNo='071-224-5999' WHERE (Employee_ID,Empl_ContactNo) =('E009','111-777-6666');
UPDATE EMPL_CONTACTNO SET Empl_ContactNo = '077-444-7869' WHERE (Employee_ID,Empl_ContactNo) =('E0010','756-888-9999');

--     Update CUS_ORDER table

update CUS_ORDER set Order_Status='Completed' where Order_ID='O013';
update CUS_ORDER set Delivery_Date='2023-08-28' where Order_ID='O014';

--     Update ORDER_ITEM table

update ORDER_ITEM set Descrption='Blouse' where (Item_No,Order_ID)=('I018','O010') ;
update ORDER_ITEM set Weight='1.5' where (Item_No,Order_ID)=('I019','O013');



select * from customer;
delete from customer where Customer_Id='C008';
delete from shop where Shop_Id='S008';
delete from payment where Payment_Id='P008';
delete from cus_contactno where  Customer_Id='C008';
delete from customer_review where  (Review_no, cus_ID)=('9','C008');
delete from DELIVERY_DRIVER where  driver_Id='D008';
delete from driver_contactno where  (Driver_Id, Driver_ContactNo)=('072-523-9310', 'D008');
delete from shop_contactno where (shop_Id,SHOP_CONTACTNO)=('S009','051-224-2999');
delete from Staff where Employee_ID = 'E009';
delete from EMPL_CONTACTNO where (Employee_ID,Empl_ContactNo) =('E0010','077-444-7869');
delete from CUS_ORDER where Order_ID ='O014';
delete from ORDER_ITEM where (Item_No,Order_ID)=('I019','O013');


/*      Simple Queries       */


--  1) Select  
 
SELECT * FROM PAYMENT WHERE Total_Amount >= 100;


--  2) Project  

SELECT Item_No, Price FROM ORDER_ITEM;


--  3) Cartesian product   

select * from CUS_ORDER cross join STAFF; 

--  4) User view  (Customers who havent place any order)

CREATE VIEW ZeroOrderCustomers AS
SELECT customer_id, First_Name, Last_Name
from customer
where NOT EXISTS(
	select * from cus_order 
	where customer.Customer_ID = cus_order.Customer_ID);
select *from ZeroOrderCustomers;

 -- 5) Renaming   

ALTER TABLE customer_review 
RENAME COLUMN Review_Content TO Content;

show create table customer_review;

Alter table staff
rename column Empl_role to Employee_Role;
show create table staff;


-- 6) Aggregation  

SELECT AVG(Weight) AS AverageWeight FROM ORDER_ITEM;



-- 7) Like
SELECT * FROM ORDER_ITEM WHERE Descrption LIKE '%shirt%';


-- Basic set operations (union, intersection, set difference, division) without user views 

--  8) union
SELECT City, street FROM CUSTOMER where First_name='Oshan'
UNION
SELECT City, street FROM shop;

--  9) Intersection
SELECT C.Delivery_Date, P.payment_Date FROM cus_order  as C 
inner join payment as P              
on C.Customer_ID= P.Customer_ID where C.Delivery_Date > '2023-05-23';

--  10)  Set Difference:
SELECT Payment_Date
FROM payment 
where Payment_Date not in 
(SELECT  Review_Date
FROM customer_Review);


--  11)  Division;
  
SELECT Item_No, ROUND(Price/weight,2 )  AS PricePerWeight
FROM order_Item;





-- 12) inner join
CREATE VIEW InnerJoinView AS
SELECT C.Customer_ID, C.First_Name, C.Last_Name, R.Rate
FROM CUSTOMER C
INNER JOIN customer_review R ON C.Customer_ID = R.cus_ID 
where R.rate > '3';


-- 13) natural join

CREATE VIEW NaturalJoinView AS
SELECT C.Customer_ID, C.First_Name, C.Last_Name, CO.total_amount, CO.delivery_date
FROM CUSTOMER C
NATURAL JOIN CUS_ORDER CO
where CO.total_amount > 60
;

-- 14) left outer join    ( Get the no.of orders delivered by EACH DRIVER )
-- **************************************
CREATE VIEW LeftOuterJoinView AS
SELECT count(O.Order_ID) as No_Of_Orders,  D.Driver_ID,D.Driver_First_Name,D.Driver_Last_Name
FROM CUS_ORDER O
LEFT OUTER JOIN DELIVERY_DRIVER D ON O.Driver_ID = D.Driver_ID
group by O.driver_ID;

 -- 15) right outer Join ( Get the  orders delivered by EACH SHOP)
CREATE VIEW RightOuterJoinView AS
SELECT O.Order_ID, S.Shop_Name,O.Delivery_date,O.Deliver_charges,O.Order_status
FROM CUS_ORDER O
RIGHT OUTER JOIN shop S  ON S.Shop_ID = O.shop_ID
where Order_status ="completed";

-- 16) ********FullOuterJoinView   // in order to get the full outer view the opposite join of rightouter view is created

CREATE VIEW LEFTFULLOUTERVIEW AS
SELECT   O.Order_ID, S.Shop_ID,O.Delivery_date,O.Deliver_charges,O.Order_status
from CUS_ORDER O
left outer JOIN shop S  ON S.Shop_ID = O.shop_ID
where O.Deliver_charges > 4;

-- 17)OuterUnionView 
CREATE VIEW OuterUnionView AS
SELECT * FROM LEFTFULLOUTERVIEW as l1
UNION ALL
SELECT * FROM RightOuterJoinView as l2;

select *from OuterUnionView;

-- 18) Nested queries-  select the first name and last name of the staff who is having max_number of orders
-- *****************

select S.first_name, S.last_name from staff as S
right join( 
select employee_Id from cus_order group by employee_ID having count(Order_Id)=(
SELECT max(no_Of_orders) 
FROM (
    SELECT COUNT(Order_ID) AS no_of_orders
    FROM cus_order
    GROUP BY employee_ID
) AS count_staff
ORDER BY no_of_orders )) as max_order_employee
on S.employee_ID= max_order_employee.employee_Id;


-- 19) Nested queries- select the first name, last name and contact_no of the customers who have payments > 100

select  First_Name,Last_Name,cus_contactno.Contact_No from customer natural join cus_contactno
	 where cus_contactno.Customer_ID in (
		select C.Customer_ID as C_ID from (customer as C natural join payment as P) 
			where P.Payment_ID in (
				select Payment_ID from payment 
					where 
						Total_Amount > 100
			)
);


-- 20) Nested queries- select the Shop_Name, order_ID and order_price of the orders that contains three or more order items

select shop.shop_Name,S.order_id,S.order_price from shop right join (
	select C.shop_ID,items_count.order_price,items_count.order_id from cus_order as C right join (
		select * from ( 
			select Order_ID, count(Item_NO) as item_count, sum(price) as order_price from order_item group by Order_ID) 
		as items_count where item_count >=3 )
	as items_count on items_count.Order_ID=C.order_ID) as S on S.Shop_Id =shop.shop_ID;
