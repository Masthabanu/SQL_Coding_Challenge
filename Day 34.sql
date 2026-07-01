USE clg_university;

-- SQL Question 1: Stored Procedure 

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(101,'John','Doe','HR',50000),
(102,'Adam','Smith','Finance',60000),
(103,'Zyan','Ishaan','IT',70000);

-- Create a stored procedure accepting EmployeeID as input. 

DELIMITER $$

CREATE PROCEDURE GetEmployeeByID(
    IN EmpID INT
)
BEGIN
    SELECT *
    FROM Employees
    WHERE EmployeeID = EmpID;
END $$

DELIMITER ;

CALL GetEmployeeByID(102);

-- Write a CREATE VIEW statement. 

CREATE VIEW EmployeeDepartmentView AS
SELECT
    EmployeeID,
    CONCAT(FirstName,' ',LastName) AS EmployeeName,
    Department
FROM Employees;

SELECT * FROM EmployeeDepartmentView;

-- SQL Question 3: Complex View  

CREATE TABLE Employee_Details (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DepartmentID INT
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

CREATE TABLE Salaries (
    EmployeeID INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Departments VALUES
(1,'HR'),
(2,'Finance'),
(3,'IT');

INSERT INTO Employee_Details VALUES
(101,'John','Doe',1),
(102,'Adam','Smith',2),
(103,'Rahul','Kumar',3);

INSERT INTO Salaries VALUES
(101,50000),
(102,60000),
(103,70000);

-- Write SQL to define a complex view with multiple joins. 

CREATE VIEW EmployeeFullDetails AS
SELECT
    e.EmployeeID,
    CONCAT(e.FirstName,' ',e.LastName) AS EmployeeName,
    d.DepartmentName,
    s.Salary
FROM Employee_Details e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
INNER JOIN Salaries s
    ON e.EmployeeID = s.EmployeeID;
    
SELECT * FROM EmployeeFullDetails;













