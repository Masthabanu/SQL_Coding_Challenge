CREATE DATABASE hospital;
USE hospital;

-- Task: Write a SQL command to create a table named Patients with fields (PatientID, PatientName, Age, Gender, AdmissionDate). 

CREATE TABLE Patients(
PatientID INT,
PatientName VARCHAR(50),
Age INT,
Gender ENUM('M', 'F'),
AdmissionDate DATE
);

-- Write a SQL command to add a new column DoctorAssigned VARCHAR(50) to the Patients table.

ALTER TABLE Patients
ADD COLUMN DoctorAssigned VARCHAR(50);

-- Write a SQL command to modify the column PatientName from VARCHAR(50) to VARCHAR(100).

ALTER TABLE Patients
MODIFY COLUMN PatientName VARCHAR(100);

-- Write a SQL command to rename the table from Patients to Patient_Info

RENAME TABLE Patients TO Patient_Info;

-- At year-end, they want to delete all patient records but keep the table. Later, they want to remove it permanently.

TRUNCATE TABLE Patient_Info;

DROP TABLE Patient_Info;






















































