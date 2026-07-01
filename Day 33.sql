USE clg_university;

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);

INSERT INTO Employee VALUES
(1,'John','David'),
(2,'Adam','Smith'),
(3,'Joseph','Vijay');

-- Write queries using UPPER, LOWER, SUBSTRING, CONCAT. 

SELECT UPPER(FirstName) AS Upper_Name
FROM Employee;

SELECT LOWER(LastName) AS Lower_Name
FROM Employee;

SELECT FirstName, SUBSTRING(FirstName,1,3) AS Short_Name
FROM Employee;

SELECT CONCAT(FirstName,' ',LastName) AS Full_Name
FROM Employee;