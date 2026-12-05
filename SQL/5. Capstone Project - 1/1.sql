CREATE TABLE IF NOT EXISTS Salesman (
    Salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    comission REAL
);

INSERT INTO Salesman (Salesman_id, name, city, comission) VALUES
('5001', 'James Hoog', 'New York', 0.15),
('5002', 'Nail Knite', 'Paris', 0.13),
('5005', 'Pit Alex', 'London', 0.11),
('5006', 'Mc Lyon', 'Paris', 0.14),
('5007', 'Paul Adam', 'Rome', 0.13),
('5003', 'Lausen Hen', 'San Jose', 0.12);

CREATE TABLE IF NOT EXISTS Customer (
    Customer_id TEXT PRIMARY KEY,
    cust_name TEXT,
    city TEXT,
    grade INTEGER,
    salesman_id TEXT,
    FOREIGN KEY (salesman_id) REFERENCES Salesman(Salesman_id)
);

INSERT INTO Customer (Customer_id, cust_name, city, grade, salesman_id) VALUES
('3002', 'Nick rimando', 'New york', 100, '5001'),
('3007', 'Brad Davis', 'Newyork', 200, '5001'),
('3005', 'Graham zusi', 'California', 200, '5002'),
('3008', 'Julian green', 'London', 300, '5002'),
('3004', 'Fabian johnson', 'Paris', 300, '5006'),
('3009', 'Geoff Cameron', 'Berlin', 100, '5003'),
('3003', 'Jozy altidor', 'Moscow', 200, '5007'),
('3001', 'Brad guzan', 'London', NULL, '5005');

CREATE TABLE IF NOT EXISTS orders( 
    ord_no TEXT PRIMARY KEY,
    purch_amt REAL,
    ord_date TEXT,
    customer_id TEXT,
    salesman_id TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customer(Customer_id),
    FOREIGN KEY (salesman_id) REFERENCES Salesman(Salesman_id)
);

INSERT INTO orders (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
('70001', 150.5, '2012/10/05', '3005', '5002'),
('70009', 270.65, '2012/09/10', '3001', '5001'),
('70002', 65.26, '2012/10/05', '3002', '5003'),
('70004', 110.5, '2012/08/17', '3009', '5007'),
('70007', 948.5, '2012/09/10', '3005', '5005'),
('70005', 2400.6, '2012/07/27', '3007', '5006');

SELECT customer.cust_name, Salesman.name, Salesman.city
FROM Customer
JOIN Salesman ON Customer.city = Salesman.city;

SELECT customer.cust_name, Salesman.name
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id;

SELECT Orders.ord_no, Customer.cust_name, Orders.customer_id, Orders.salesman_id
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.Customer_id
JOIN Salesman ON Orders.salesman_id = Salesman.Salesman_id
WHERE Customer.city <> Salesman.city;

SELECT Orders.ord_no, Customer.cust_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;

SELECT Customer.cust_name AS "Customer", Customer.grade AS "Grade"
FROM Orders 
JOIN Salesman ON Orders.salesman_id = Salesman.salesman_id 
JOIN Customer ON Orders.customer_id = Customer.customer_id;

SELECT Customer.cust_name AS "Customer",
Customer.city AS "City",
Salesman.name AS "Salesman",
Salesman.comission
FROM Customer
JOIN Salesman ON Customer.salesman_id = Salesman.salesman_id
WHERE Salesman.comission BETWEEN 0.12 AND 0.14;

SELECT Orders.ord_no, Customer.cust_name,Salesman.comission AS "Comission%",
Orders.purch_amt * Salesman.comission AS "Comission"
FROM Orders
JOIN Salesman ON Orders.Salesman_id = Salesman.salesman_id
JOIN Customer ON Orders.customer_id = Customer.customer_id
WHERE Customer.grade >= 200;

Select *
FROM Customer
JOIN Orders ON Customer.customer_id = Orders.customer_id
WHERE Orders.ord_date= '2012/10/05';