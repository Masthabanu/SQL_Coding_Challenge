USE clg_university;

-- SQL Question 1: String Functions 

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

-- SQL Question 2: Date Functions 

CREATE TABLE EmployeeDetails (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    JoiningDate DATE
);

INSERT INTO EmployeeDetails VALUES
(1,'John','2020-05-15'),
(2,'Adam','2018-08-20'),
(3,'Joseph','2022-01-10');

-- Use DATE functions like YEAR(), DATEDIFF(), NOW(). 

SELECT Name, YEAR(JoiningDate) AS Joining_Year
FROM EmployeeDetails;

SELECT NOW() AS Current_DateTime;

SELECT Name,
DATEDIFF(NOW(), JoiningDate) AS Days_Worked
FROM EmployeeDetails;

-- SQL Question 3: User-defined Function 

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);

INSERT INTO Student VALUES
(1,'Mastha','Banu'),
(2,'Sughail','Shakul'),
(3,'Zayn','Ishaan');

-- Write and test a UDF combining FirstName + LastName. 

DELIMITER $$

CREATE FUNCTION GetFullName(
    FName VARCHAR(50),
    LName VARCHAR(50)
)
RETURNS VARCHAR(120)
DETERMINISTIC
BEGIN
    RETURN CONCAT(FName,' ',LName);
END $$

DELIMITER ;

SELECT StudentID,
GetFullName(FirstName, LastName) AS Full_Name
FROM Student;






