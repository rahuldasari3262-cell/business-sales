CREATE DATABASE RetailDB;
USE RetailDB;
CREATE TABLE Orders
(
OrderID VARCHAR(30),
OrderDate DATE,
CustomerName VARCHAR(100),
Region VARCHAR(30),
State VARCHAR(50),
Category VARCHAR(50),
SubCategory VARCHAR(50),
ProductName VARCHAR(150),
Sales DECIMAL(10,2),
Quantity INT,
Discount DECIMAL(5,2),
Profit DECIMAL(10,2)
);

INSERT INTO Orders
(OrderID, OrderDate, CustomerName, Region, State, Category, SubCategory, ProductName, Sales, Quantity, Discount, Profit)
VALUES
('ORD001','2025-01-05','Rahul Kumar','South','Andhra Pradesh','Technology','Laptops','Dell Inspiron 15',65000.00,1,0.10,8500.00),

('ORD002','2025-01-08','Anita Sharma','West','Maharashtra','Furniture','Chairs','Ergonomic Office Chair',12000.00,2,0.05,2500.00),

('ORD003','2025-01-10','Vijay Rao','North','Delhi','Office Supplies','Binders','A4 Ring Binder',1500.00,5,0.00,300.00),

('ORD004','2025-01-12','Sneha Patel','East','West Bengal','Technology','Phones','Samsung Galaxy A55',32000.00,1,0.08,4500.00),

('ORD005','2025-01-15','Arjun Singh','South','Tamil Nadu','Furniture','Tables','Wooden Office Table',18000.00,1,0.10,3500.00),

('ORD006','2025-01-18','Priya Reddy','West','Gujarat','Office Supplies','Storage','Plastic Storage Box',2500.00,4,0.05,600.00),

('ORD007','2025-01-20','Kiran Kumar','North','Punjab','Technology','Accessories','Wireless Mouse',1200.00,3,0.00,400.00),

('ORD008','2025-01-22','Meera Nair','South','Kerala','Technology','Laptops','HP Pavilion 14',58000.00,1,0.12,7000.00),

('ORD009','2025-01-25','Ravi Teja','East','Odisha','Furniture','Bookcases','Wooden Bookcase',9500.00,2,0.07,1800.00),

('ORD010','2025-01-28','Pooja Verma','West','Rajasthan','Office Supplies','Paper','A4 Printing Paper Pack',900.00,10,0.02,250.00);

SELECT *
FROM Orders
WHERE Sales IS NULL;

SELECT OrderID,
COUNT(*)
FROM Orders
GROUP BY OrderID
HAVING COUNT(*)>1;

SELECT
ProductName,
Profit,

CASE

WHEN Profit<0 THEN 'Loss'

WHEN Profit BETWEEN 0 AND 500 THEN 'Average'

ELSE 'High Profit'

END AS ProfitStatus

FROM Orders;

SELECT
SUM(Sales)
FROM Orders;

SELECT
AVG(Profit)
FROM Orders;

SELECT
MAX(Sales)
FROM Orders;

SELECT

Region,

SUM(Sales) AS TotalSales,

SUM(Profit) AS TotalProfit

FROM Orders

GROUP BY Region;

SELECT

Region,

SUM(Sales) TotalSales

FROM Orders

GROUP BY Region

HAVING SUM(Sales)>100000;


SELECT *

FROM Orders

WHERE Sales>

(

SELECT AVG(Sales)

FROM Orders

);

SELECT

ProductName,

Sales,

RANK()

OVER

(ORDER BY Sales DESC)

AS Ranking

FROM Orders;


