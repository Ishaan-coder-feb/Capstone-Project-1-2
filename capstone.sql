CREATE TABLE IF NOT EXISTS salesman1 (
  salesman_id TEXT,
  name TEXT,
  city TEXT,
  commission TEXT
);

INSERT INTO salesman1 (salesman_id, name, city, commission)
VALUES
  ('5001', 'James Hoog', 'New York', '0.15'),
  ('5002', 'Nail Knite', 'Paris', '0.13'),
  ('5005', 'Pit Alex', 'London', '0.11'),
  ('5006', 'Mc Lyon', 'Paris', '0.14'),
  ('5007', 'Paul Adam', 'Rome', '0.13'),
  ('5003', 'Lauson Hen', 'San Jose', '0.12');

CREATE TABLE IF NOT EXISTS customer1 (
  cust_id TEXT,
  cust_name TEXT,
  city TEXT,
  commission TEXT,
  salesman_id TEXT
);

INSERT INTO customer1 (cust_id, cust_name, city, commission, salesman_id)
VALUES
  ('3002', 'nick rimando', 'new york', '100', '5001'),
  ('3007', 'brad davis', 'new york', '200', '5001'),
  ('3005', 'graham zusi', 'california', '200', '5002'),
  ('3008', 'julian green', 'london', '300', '5002'),
  ('3004', 'fabian johnson', 'paris', '300', '5006'),
  ('3009', 'geoff cameron', 'berlin', '100', '5003'),
  ('3003', 'jozy altidor', 'moscow', '200', '5007'),
  ('3001', 'brad guzan', 'london', '', '5005');

CREATE TABLE IF NOT EXISTS Orders1 (
  ord_no TEXT PRIMARY KEY,
  purch_amt TEXT,
  ord_date TEXT,
  customer_id TEXT,
  salesman_id TEXT
);

INSERT INTO Orders1 (ord_no, purch_amt, ord_date, customer_id, salesman_id)
VALUES
  ('70001', '150.5', '2012-10-05', '3005', '5002'),
  ('70009', '270.65', '2012-09-10', '3001', '5001'),
  ('70002', '65.26', '2012-10-05', '3002', '5003'),
  ('70004', '110.5', '2012-08-17', '3009', '5007'),
  ('70007', '948.5', '2012-09-10', '3005', '5005'),
  ('70005', '2400.6', '2012-07-27', '3007', '5006');

SELECT * FROM customer1;

SELECT * FROM salesman1;

SELECT * FROM Orders1;

SELECT *
FROM customer1
JOIN salesman1 ON customer1.city = salesman1.city;

SELECT *
FROM customer1
JOIN salesman1 ON customer1.salesman_id = salesman1.salesman_id;

SELECT Orders1.ord_no, customer1.cust_name
FROM Orders1
JOIN customer1 ON Orders1.customer_id = customer1.cust_id;

-- Customers with non-empty commission/grade values
SELECT customer1.cust_name AS "Customer", customer1.commission AS "Grade"
FROM Orders1
JOIN salesman1 ON Orders1.salesman_id = salesman1.salesman_id
JOIN customer1 ON Orders1.customer_id = customer1.cust_id
WHERE customer1.commission IS NOT NULL AND customer1.commission <> '';

SELECT
  customer1.cust_name AS "Customer",
  customer1.city AS "CITY",
  salesman1.name AS "Salesman",
  salesman1.commission
FROM customer1
JOIN salesman1 ON customer1.salesman_id = salesman1.salesman_id
WHERE salesman1.commission BETWEEN '0.12' AND '0.14';

SELECT
  Orders1.ord_no,
  customer1.cust_name,
  salesman1.commission AS "Commission%",
  Orders1.purch_amt * salesman1.commission AS "Commission"
FROM Orders1
JOIN salesman1 ON Orders1.salesman_id = salesman1.salesman_id
JOIN customer1 ON Orders1.customer_id = customer1.cust_id
WHERE CAST(customer1.commission AS REAL) >= 200;

SELECT *
FROM customer1
JOIN Orders1 ON customer1.cust_id = Orders1.customer_id
WHERE Orders1.ord_date = '2012-10-05';