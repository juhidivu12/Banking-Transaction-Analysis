CREATE DATABASE banking_analysis;
USE banking_analysis;
CREATE TABLE transactions (
    transaction_id VARCHAR(20),
    customer_id VARCHAR(20),
    transaction_date DATE,
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2),
    merchant VARCHAR(100),
    category VARCHAR(50),
    city VARCHAR(50),
    payment_mode VARCHAR(50)
);
SHOW TABLES;
SELECT COUNT(*) FROM transactions;
SELECT COUNT(*) AS total_records
FROM transactions;
TRUNCATE TABLE transactions;
INSERT INTO transactions
(transaction_id, customer_id, transaction_date, transaction_type, amount, merchant, category, city, payment_mode)
VALUES
('T1001','C001','2025-01-05','Debit',2500,'Amazon','Shopping','Mumbai','UPI'),
('T1002','C002','2025-01-06','Debit',1200,'Zomato','Food','Pune','Credit Card'),
('T1003','C003','2025-01-07','Credit',50000,'Salary','Income','Mumbai','Bank Transfer'),
('T1004','C004','2025-01-08','Debit',3500,'Flipkart','Shopping','Nashik','UPI'),
('T1005','C005','2025-01-09','Debit',800,'Swiggy','Food','Mumbai','Debit Card'),
('T1006','C001','2025-01-10','Debit',4500,'Reliance Fresh','Groceries','Mumbai','UPI'),
('T1007','C002','2025-01-11','Debit',15000,'Croma','Electronics','Thane','Credit Card'),
('T1008','C003','2025-01-12','Debit',2200,'Uber','Travel','Mumbai','UPI'),
('T1009','C004','2025-01-13','Credit',55000,'Salary','Income','Pune','Bank Transfer'),
('T1010','C005','2025-01-14','Debit',1200,'BookMyShow','Entertainment','Mumbai','UPI');
SELECT COUNT(*) AS total_records
FROM transactions;
SELECT category,
SUM(amount) AS total_spending
FROM transactions
GROUP BY category
ORDER BY total_spending DESC;
SELECT SUM(amount) AS total_amount
FROM transactions;
SELECT AVG(amount) AS avg_transaction
FROM transactions;
SELECT city,
SUM(amount) AS total_spending
FROM transactions
GROUP BY city
ORDER BY total_spending DESC;
SELECT payment_mode,
COUNT(*) AS total_transactions
FROM transactions
GROUP BY payment_mode
ORDER BY total_transactions DESC;
SELECT merchant,
SUM(amount) AS spending
FROM transactions
GROUP BY merchant
ORDER BY spending DESC;
SELECT customer_id,
SUM(amount) AS total_spending
FROM transactions
GROUP BY customer_id
ORDER BY total_spending DESC;


