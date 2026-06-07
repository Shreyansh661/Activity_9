--CREATE TABLE Customers(
--    Customer_id INT ,
--    name text PRIMARY Key,
--    grade int,
--    city text,
--    Salesman_id real
--);

--CREATE TABLE Salesmans(
--    Salesman_id INT PRIMARY KEY,
--    name text,
--    city text,
--    commition real
--);

--CREATE TABLE Orders(
--    ord_no int PRIMARY KEY,
--    purch_amt real,
--    ord_date text,
--    customer_id int,
--    Salesman_id int
--);

--INSERT into Customers
--VALUES  (3002,'Sam',100,'NYC',5001),
--        (3007,'Dave',200,'Arazona',5002),
--        (3005,'Jhones',200,'NYC',5001),
--        (3005,'Jhones',200,'NYC',5001),
--        (3005,'Jhones',200,'NYC',5001),
--        (3005,'Jhones',200,'NYC',5001),
--        (3005,'Jhones',200,'NYC',5001),
--        (3005,'Jhones',200,'NYC',5001),
--        (3008,'Juliun',300,'London',5002),
--        (3004,'Fabian',300,'Paris',5003),
--        (3009,'Geoff',100,'Berlin',5003),
--        (3003,'Jozy',200,'Moscow',5007),
--        (3001,'Brad',NULL,'London',5003);
--
--INSERT into Orders
--VALUES  (70001,150.5,'2012-10-05',3005,5002),
--        (70009,270.65,'2012-09-10',3001,5001),
--        (70002,65.26,'2012-10-05',3002,5003),
--        (70004,110.5,'2012-08-17',3009,5007),
--        (70007,948.5,'2012-09-10',3005,5005),
--        (70005,2400.6,'2012-07-27',3007,5006);
--
--INSERT into Salesmans(Salesman_id,name,city,commition)
--VALUES  (5001,'James','NYC',0.15),
--        (5002,'Nail','Paris',0.13),
--        (5005,'Pit','London',0.11),
--        (5006,'Lyon','Paris',0.14),
--        (5007,'Paul','Rome',0.13),
--        (5003,'Lauson','San jose',0.12);

SELECT * from Salesmans;
SELECT * from Customers;
SELECT * from Orders;

SELECT Customers.name,Salesmans.name as "Salesman name"
from Customers
join Salesmans on Customers.city = Salesmans.city;


SELECT Customers.name, Salesmans.name as "Salesman name"
from Customers
join Salesmans on Customers.Salesman_id = Salesmans.Salesman_id;

SELECT Orders.ord_no, Customers.name as "Customer name" ,Salesmans.name as "Salesman name", Salesmans.city as "S_city", Customers.city as "C_city"
from Orders
join Customers on Orders.customer_id = Customers.Customer_id
join Salesmans on Orders.Salesman_id = Salesmans.Salesman_id
where Customers.city <> Salesmans.city;

SELECT Orders.ord_no, Customers.name as "Customer name"
from Orders
join Customers on Customers.Customer_id = Orders.customer_id;

SELECT Customers.name as "Customer name", Salesmans.name as "Salesman name",Salesmans.commition
from Customers
join Salesmans on Customers.Salesman_id = Salesmans.Salesman_id
WHERE Salesmans.commition BETWEEN 0.12 and 0.15;

SELECT Orders.ord_no,Orders.ord_date, Customers.name as "Customer name"
from Orders
join Customers on Orders.customer_id = Customers.Customer_id
WHERE Orders.ord_date = '2012-09-10'; 