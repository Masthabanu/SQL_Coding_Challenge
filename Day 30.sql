CREATE DATABASE University;
USE University;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(50),
    Email VARCHAR(100),
    Course VARCHAR(20),
    GPA DECIMAL(3 , 1 )
);

INSERT INTO Students
VALUES
(1, 'Arun', 'Computer Science', 'arun@gmail.com', 'BCA', 8.5),
(2, 'Priya', 'Commerce', NULL, 'BCom', 7.2),
(3, 'Rahul', 'Computer Science', 'rahul@gmail.com', 'BCA', 9.1),
(4, 'Divya', 'Mathematics', NULL, 'BSc', 6.8),
(5, 'Karthik', 'Commerce', 'karthik@gmail.com', 'BCom', 7.8),
(6, 'Meena', 'Physics', 'meena@gmail.com', 'BSc', 8.9);

SELECT * FROM Students;

-- Write a SQL query to return distinct department names. 

SELECT DISTINCT Department
FROM Students;

-- Write queries to find students with NULL and NOT NULL emails. 

SELECT * FROM Students
WHERE Email IS NULL;

SELECT * FROM Students
WHERE Email IS NOT NULL;

-- Filter students enrolled in specific courses or within certain GPA ranges using  IN, BETWEEN, and NOT BETWEEN operators.

SELECT * FROM Students
WHERE Course IN ('BCA','BCom');

SELECT * FROM Students
WHERE Course NOT IN ('BCA','BCom');

SELECT * FROM Students
WHERE GPA BETWEEN 8 AND 9;

SELECT * FROM Students
WHERE GPA NOT BETWEEN 8 AND 9;











