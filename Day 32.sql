CREATE DATABASE Clg_University;
USE Clg_University;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50)
);

CREATE TABLE Enrollments (
    StudentID INT,
    CourseID INT
);

INSERT INTO Students VALUES
(1,'Arun'),
(2,'Priya'),
(3,'Rahul'),
(4,'Divya'),
(5,'Karthik');

INSERT INTO Courses VALUES
(101,'Python'),
(102,'Java'),
(103,'SQL'),
(104,'Data Science');

INSERT INTO Enrollments VALUES
(1,101),
(2,102),
(3,103),
(4,101),
(6,104);

SELECT * FROM enrollments;
SELECT * FROM Students;
SELECT * FROM courses;

-- Write a query joining Students and Courses.

SELECT s.StudentID,
       s.StudentName,
       c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

-- Use LEFT JOIN and RIGHT JOIN between Students and Enrollments. 

SELECT s.StudentName,
       e.CourseID
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID;

SELECT s.StudentName,
       e.CourseID
FROM Students s
RIGHT JOIN Enrollments e
ON s.StudentID = e.StudentID;

-- Write queries demonstrating UNION and UNION ALL. 

CREATE TABLE CurrentEmployees (
    EmployeeName VARCHAR(50)
);

CREATE TABLE PastEmployees (
    EmployeeName VARCHAR(50)
);

INSERT INTO CurrentEmployees VALUES
('Arun'),
('Priya'),
('Rahul');

INSERT INTO PastEmployees VALUES
('Rahul'),
('Divya'),
('Karthik');

SELECT EmployeeName FROM CurrentEmployees
UNION
SELECT EmployeeName FROM PastEmployees;

SELECT EmployeeName FROM CurrentEmployees
UNION ALL
SELECT EmployeeName FROM PastEmployees;










