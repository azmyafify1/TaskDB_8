CREATE DATABASE Barwon_Health
GO
USE Barwon_Health
GO

CREATE TABLE Doctors (
ID INT PRIMARY KEY ,
Name VARCHAR (50),
Email VARCHAR (50),
phone VARCHAR (50),
Specialty VARCHAR (50),
YearsExperience INT 
)

CREATE TABLE Patients (
UR_Number INT PRIMARY KEY ,
P_Name VARCHAR (50),
Addres VARCHAR (50),
Age INT, 
Email VARCHAR (50),
phone VARCHAR (50),
Medicare_Num VARCHAR (50) ,
Doctors_ID INT,
FOREIGN KEY(Doctors_ID)REFERENCES Doctors(ID)
)

CREATE TABLE Companies (
CompanyName VARCHAR (50) PRIMARY KEY,
Address VARCHAR (50),
phone VARCHAR (50),
)
CREATE TABLE Drugs (
ID INT PRIMARY KEY,
trade_name VARCHAR (50),
drug_strength VARCHAR (50),
CompanyName VARCHAR (50) ,
foreign key(CompanyName) references Companies(CompanyName)
)
CREATE TABLE prescription (
ID INT PRIMARY KEY,
date VARCHAR (50),
quantity VARCHAR (50),
Doctors_ID INT,
patient_UR_Number INT,
foreign key(Doctors_ID) references Doctors(ID),
foreign key(patient_UR_Number) references patients(UR_Number)
)
CREATE TABLE Drugs_prescription(
Drugs_ID INT,
prescription_ID INT,
PRIMARY KEY (Drugs_ID,prescription_ID),
foreign key(Drugs_ID)references Drugs(ID),
foreign key(prescription_ID) references prescription(ID),
)

ALTER TABLE Drugs
ALTER COLUMN trade_name VARCHAR(200);

ALTER TABLE Drugs
ALTER COLUMN drug_strength VARCHAR(200);

--ALTER TABLE Drugs
--ALTER COLUMN CompanyName VARCHAR(200);
