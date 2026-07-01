CREATE DATABASE ECommerce;
USE ECommerce;


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1, 'Laptop', 65000),
(2, 'Mobile', 25000),
(3, 'Headphones', 3000),
(4, 'Smart Watch', 12000),
(5, 'Tablet', 35000),
(6, 'Camera', 50000);

SELECT * FROM Products;

-- In an e-commerce system, show the top 3 highest-priced products. 

SELECT * FROM Products
ORDER BY Price DESC
LIMIT 3;

-- Management wants statistics of sales data using COUNT, SUM, AVG, MAX, MIN on Sales table. 

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Sales VALUES
(1, 1, 65000),
(2, 2, 25000),
(3, 5, 35000),
(4, 2, 25000),
(5, 4, 12000),
(6, 6, 50000);

SELECT * FROM Sales;

SELECT COUNT(*) AS Total_Sales FROM Sales;
SELECT SUM(Amount) AS Total_Amt FROM Sales;
SELECT ROUND(AVG(Amount),2) AS Avg_Sales FROM Sales;
SELECT MIN(Amount) AS Min_Amt FROM Sales;
SELECT MAX(Amount) AS Max_Amt FROM Sales;

-- Find departments with more than 10 employees using GROUP BY and HAVING. 

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50)
);

INSERT INTO Employees VALUES
(1,'A','HR'),
(2,'B','HR'),
(3,'C','HR'),
(4,'D','HR'),
(5,'E','HR'),
(6,'F','HR'),
(7,'G','HR'),
(8,'H','HR'),
(9,'I','HR'),
(10,'J','HR'),
(11,'K','HR'),
(12,'L','IT'),
(13,'M','IT'),
(14,'N','IT'),
(15,'O','IT'),
(16,'P','IT'),
(17,'Q','Finance'),
(18,'R','Finance'),
(19,'S','Finance');

SELECT Department, COUNT(*) Employee_Count
FROM employees
GROUP BY Department
HAVING COUNT(*) > 10;





















