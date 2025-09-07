--1.SELECT: Retrieve all columns from the Doctor table.
select *
from Doctors ;

--2.ORDER BY: List patients in the Patient table in ascending order of their ages.
select *
from patients
order by Age ASC;

--3.OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record.
SELECT *
FROM Patients
ORDER BY UR_Number
OFFSET 4 ROWS  
FETCH NEXT 10 ROWS ONLY;

--4.SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
select TOP (5)*
from Doctors
order by ID;
--5.SELECT DISTINCT: Get a list of unique address from the Patient table.
select DISTINCT Addres
from Patients;	

--6.WHERE: Retrieve patients from the Patient table who are aged 25.
select *
from Patients
where Age=25;
--7.NULL: Retrieve patients from the Patient table whose email is not provided.
select *
from Patients
where Email is null;
--8.AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'.
select *
from Doctors
where YearsExperience=5 AND Specialty ='Cardiology';
--9.IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'.
select *
from Doctors
where Specialty in ('Dermatology' , 'Oncology');
--10.BETWEEN: Retrieve patients from the Patient table whose ages are between 18 and 30.
select *
from Patients 
where Age BETWEEN 18 and 30;
--11.LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
select * 
from Doctors
where Name like'%DR.';

--12.Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
SELECT Name AS DoctorName, Email AS DoctorEmail
FROM Doctors;

--13.Joins: Retrieve all prescriptions with corresponding patient names.

--14.GROUP BY: Retrieve the count of patients grouped by their cities.
select  Addres AS City ,COUNT(*) numPatient
from Patients
Group by Addres ;
--15.HAVING: Retrieve cities with more than 3 patients.
select Addres AS City ,COUNT(*) numPatient
from Patients
group by Addres
HAVING COUNT(*) >3;

--16.EXISTS: Retrieve patients who have at least one prescription
SELECT * 
FROM Patients p
WHERE EXISTS (
    SELECT 1
    FROM prescription pr
    WHERE pr.patient_UR_Number = p.UR_Number
);


--17.UNION: Retrieve a combined list of doctors and patients.
SELECT 
    ID AS id,
    Name AS name,
    Specialty AS role_or_info,
    Email,
    phone
FROM Doctors

UNION

SELECT 
    UR_Number AS id,
    P_Name AS name,
    'Patient' AS role_or_info,
    Email,
    phone
FROM Patients;

--18.INSERT: Insert a new doctor into the Doctor table.
INSERT INTO Doctors (ID, Name, Email, phone, Specialty, YearsExperience)
VALUES (60, 'Dr. Ahmed', 'ahmed@example.com', '01012345678', 'Cardiology', 60);

--19.INSERT Multiple Rows: Insert multiple patients into the Patient table.
INSERT INTO Patients 
(UR_Number, P_Name, Addres, Age, Email, phone, Medicare_Num, Doctors_ID)
VALUES
(101, 'Ali', 'Cairo', 30, 'ali@example.com', '01011112222', 'M12345', 1),
(102, 'Sara', 'Giza', 25, 'sara@example.com', '01033334444', 'M12346', 2),
(103, 'Omar', 'Alex', 40, 'omar@example.com', '01055556666', 'M12347', 1);


--20.UPDATE: Update the phone number of a doctor.
UPDATE Doctors
SET phone = '01099998888'
WHERE ID = 1;

--21.UPDATE JOIN: Update the city of patients who have a prescription from a specific doctor.
UPDATE p
SET p.City = 'Cairo'
FROM Patients p
INNER JOIN Prescription pr 
    ON p.UR_Number = pr.patient_UR_Number
WHERE pr.doctor_id = 3;

--22.DELETE: Delete a patient from the Patient table.
UPDATE p
SET p.Addres = 'Cairo'
FROM Patients p
INNER JOIN Prescription pr 
    ON p.UR_Number = pr.patient_UR_Number
WHERE pr.Doctors_ID = 3;


--23.Transaction: Insert a new doctor and a patient, ensuring both operations succeed or fail together.
BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO Doctors (ID, Name, Email, phone, Specialty, YearsExperience)
    VALUES (20, 'Dr. Ali Hassan', 'ali.hassan@example.com', '0101234567', 'Cardiology', 10);

    INSERT INTO Patients (UR_Number, P_Name, Addres, Age, Email, phone, Medicare_Num, Doctors_ID)
    VALUES (2001, 'Ahmed Samir', 'Cairo', 35, 'ahmed.samir@example.com', '0109876543', 'M2001', 20);

    COMMIT TRANSACTION;
    PRINT 'Transaction succeeded';

END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT 'Transaction failed';
END CATCH;
