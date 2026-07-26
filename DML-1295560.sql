USE Hospital_DB
GO


--DDL-1.Insert Table Data---
----Insert into Patients----
INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (1,'Winston', 'Ruel', '1999-11-29', 'M', '017294445');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (2,'Rahim', 'Uddin', '1995-03-15', 'M', '01712345678');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (3,'Karim', 'Hossain', '1988-07-22', 'M', '01823456789');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (4,'Ayesha', 'Begum', '1992-01-10', 'F', '01934567890');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (5,'Nusrat', 'Jahan', '1999-05-18', 'F', '01645678901');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (6,'Tanvir', 'Ahmed', '1990-09-30', 'M', '01756789012');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (7,'Farhana', 'Akter', '1997-12-14', 'F', '01867890123');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (8,'Sabbir', 'Rahman', '1985-06-05', 'M', '01978901234');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (9,'Mim', 'Khatun', '2001-02-25', 'F', '01689012345');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (10,'Shakil', 'Islam', '1993-08-19', 'M', '01790123456');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (11,'Jannatul', 'Ferdous', '1996-11-03', 'F', '01801234567');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (12,'Mahmud', 'Hasan', '1989-04-27', 'M', '01911234567');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (13,'Sumaiya', 'Rahman', '2000-07-09', 'F', '01622334455');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (14,'Rifat', 'Chowdhury', '1994-10-21', 'M', '01733445566');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (15,'Tania', 'Sultana', '1998-03-12', 'F', '01844556677');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (16,'Arif', 'Mahmud', '1987-12-01', 'M', '01955667788');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (17,'Laboni', 'Akter', '2002-06-17', 'F', '01666778899');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (18,'Imran', 'Khan', '1991-09-25', 'M', '01777889900');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (19,'Sharmin', 'Nahar', '1993-05-06', 'F', '01888990011');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (20,'Rakib', 'Hassan', '1997-01-28', 'M', '01999001122');

INSERT INTO Patients (PatientID,First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (21,'Faria', 'Tasnim', '2001-04-11', 'F', '01610111213');

INSERT INTO Patients (PatientID, First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (22,'Rahim', 'Uddin', '1998-07-15', 'M', '01723456789');

INSERT INTO Patients (PatientID, First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (23,'Nusrat', 'Jahan', '2000-02-21', 'F', '01834567891');

INSERT INTO Patients (PatientID, First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (24,'Tanvir', 'Ahmed', '1997-11-30', 'M', '01945678912');


---Insert into Doctors---
INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (1,'Badruddoza', 'Zobaede', 'Cardiologist' );

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (2,'Abdul', 'Karim', 'Neurologist');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (3,'Farhana', 'Rahman', 'Gynecologist');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (4,'Tanvir', 'Ahmed', 'Orthopedic');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (5,'Nusrat', 'Jahan', 'Dermatologist');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (6,'Mahmudul', 'Hasan', 'Pediatrician');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (7,'Sharmin', 'Sultana', 'ENT Specialist');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (8,'Rafiqul', 'Islam', 'General Physician');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (9,'Tasnim', 'Akter', 'Ophthalmologist');

INSERT INTO Doctors (DoctorID,First_Name, Last_Name, Specialty)
VALUES (10,'Imran', 'Hossain', 'Urologist');


---Insert into Appointments---
INSERT INTO Appointments (AppointmentID,DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (1,1,1, '2026-01-01', '10:00:00', 'Regular check-up');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (2, 2, 2, '2026-01-02', '11:30:00', 'Diabetes follow-up consultation');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (3, 3, 3, '2026-01-03', '09:45:00', 'Blood pressure monitoring');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (4, 4, 4, '2026-01-04', '12:15:00', 'General health check-up');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (5, 5, 5, '2026-01-05', '02:00:00', 'Skin allergy treatment');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (6, 6, 6, '2026-01-06', '03:30:00', 'Child vaccination');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (7, 7, 7, '2026-01-07', '10:15:00', 'Heart specialist consultation');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (8, 8, 8, '2026-01-08', '01:00:00', 'Orthopedic examination');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (9, 9, 9, '2026-01-09', '04:45:00', 'Eye specialist appointment');

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, Appointment_Date, Appointment_Time, Description)
VALUES (10, 10, 10, '2026-01-10', '05:30:00', 'Dental check-up');


---Insert into Test_Report---
INSERT INTO Test_Report (TestID,PatientID, TestType, Result)
VALUES (101, 1, 'Chest X-ray', 'Normal');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (102, 2, 'Complete Blood Count (CBC)', 'Mild anemia detected');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (103, 3, 'Blood Glucose (Fasting)', 'High blood sugar level');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (104, 4, 'Dengue NS1 Antigen Test', 'Positive');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (105, 5, 'Urine Routine Examination', 'Urinary tract infection detected');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (106, 6, 'Liver Function Test (LFT)', 'Elevated liver enzymes');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (107, 7, 'Kidney Function Test (KFT)', 'Creatinine slightly high');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (108, 8, 'ECG', 'Normal sinus rhythm');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (109, 9, 'Lipid Profile', 'High cholesterol level');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (110, 10, 'Thyroid Function Test (TSH)', 'TSH elevated');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (111, 11, 'Chest X-ray', 'Mild lung infection');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (112, 12, 'Blood Glucose (Random)', 'Within normal range');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (113, 13, 'Malaria Parasite Test', 'Negative');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (114, 14, 'COVID-19 RT-PCR', 'Negative');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (115, 15, 'Hemoglobin Test', 'Low hemoglobin level');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (116, 16, 'Serum Electrolytes', 'Sodium slightly low');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (117, 17, 'Ultrasound (Abdomen)', 'Fatty liver grade 1');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (118, 18, 'Eye Vision Test', 'Myopia detected');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (119, 19, 'Stool Examination', 'No parasites found');

INSERT INTO Test_Report (TestID, PatientID, TestType, Result)
VALUES (120, 20, 'Blood Pressure Check', '140/90 mmHg - High');


---Insert into Billing----
INSERT INTO Billing (Bill_ID,PatientID,Amount,PaymentStatus)
VALUES (1,1, 1500.00,'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (2, 2, 2500.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (3, 3, 800.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (4, 4, 3200.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (5, 5, 5000.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (6, 6, 1200.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (7, 7, 4500.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (8, 8, 2300.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (9, 9, 1750.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (10, 10, 6000.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (11, 11, 950.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (12, 12, 2800.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (13, 13, 15000.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (14, 14, 4200.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (15, 15, 3100.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (16, 16, 750.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (17, 17, 9800.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (18, 18, 2600.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (19, 19, 5400.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (20, 20, 1100.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (21, 21, 500.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (22, 22, 900.00, 'Paid');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (23, 23, 300.00, 'Pending');

INSERT INTO Billing (Bill_ID, PatientID, Amount, PaymentStatus)
VALUES (24, 24, 600.00, 'Pending');


---DML-2.Basic Queries---
SELECT TOP 5 * FROM Billing
ORDER BY Bill_ID DESC

---DML-3.Filtering---
SELECT * FROM Billing
WHERE Amount > 500
AND PaymentStatus = 'Pending'

---DML-4.Appointments excluding some doctor specialties---------
SELECT * FROM Doctors
WHERE Specialty NOT IN ('Cardiologist','Neurologist','Gynecologist')

---DML-5.Appointments between dates---------
SELECT * FROM Appointments
WHERE Appointment_Date BETWEEN '2026-01-01' AND '2026-01-31'

---DML-6.LIKE & Pattern--
SELECT * FROM Patients
WHERE First_Name LIKE 'S%'

---DML-7.Contact names containing vowels---------
SELECT * FROM Patients
WHERE First_Name LIKE '%a%'
OR First_Name LIKE '%e%'
OR First_Name LIKE '%i%'
OR First_Name LIKE '%o%'
OR First_Name LIKE '%u%'

---DML-8.Patients whose name starts with M---------
SELECT * FROM Patients
WHERE First_Name LIKE '[M]%'

---DML-9.First letter N but second letter not F---------
SELECT * FROM Patients
WHERE First_Name LIKE '[^F]%'

---DML-10.Retrieve 11–20 records---------
SELECT PatientID,First_Name,Last_Name,Gender FROM Patients 
ORDER BY PatientID OFFSET 10 ROWS FETCH NEXT 10 ROWS ONLY 

---DML-11.GROUP BY & HAVING---------
SELECT PatientID, AVG(Amount) AS AvgBill FROM Billing
GROUP BY PatientID
HAVING AVG(Amount) > 2000

---DML-12.CUBE------
SELECT PatientID, PaymentStatus, SUM(Amount) AS TotalSum FROM Billing
GROUP BY CUBE (PatientID, PaymentStatus)

---DML-13.ROLLUP----
SELECT PatientID, SUM(Amount) SumAmount FROM Billing
GROUP BY ROLLUP (PatientID)

---DML-14.GROUPING SETS----
SELECT PatientID, PaymentStatus, SUM(Amount) TotalSum FROM Billing
GROUP BY GROUPING SETS((PatientID),(PaymentStatus),(PatientID, PaymentStatus),())
ORDER BY PatientID, PaymentStatus

---DML-15.OVER------
SELECT Bill_ID, PatientID, Amount,SUM(Amount) OVER(PARTITION BY PatientID) AS TotalPerPatient
FROM Billing

---DML-16.Subquery-----
SELECT * FROM Patients
WHERE PatientID IN(SELECT PatientID FROM Appointments)

---DML-17.ANY------
SELECT * FROM Billing WHERE Amount > ANY
(SELECT Amount FROM Billing WHERE PaymentStatus='Paid')

---DML-18.ALL------
SELECT * FROM Billing WHERE Amount > ALL
(SELECT Amount FROM Billing WHERE PaymentStatus='Pending')

---DML-19.SOME-----
SELECT * FROM Billing WHERE Amount > SOME
(SELECT Amount FROM Billing WHERE PaymentStatus='Paid')

---DML-20.Correlated subquery-----
SELECT * FROM Appointments AS OuterA1
WHERE Appointment_Date =
(SELECT MAX(Appointment_Date)FROM Appointments AS InnerA2
WHERE OuterA1.PatientID = InnerA2.PatientID)

---DML-21.EXISTS-----
SELECT * FROM Patients AS p
WHERE EXISTS
(SELECT * FROM Billing AS b WHERE b.PatientID = p.PatientID)

---DML-22.CTE------
SELECT * FROM Appointments AS OuterA1
WHERE Appointment_Date =
(SELECT MAX(Appointment_Date)FROM Appointments AS InnerA2
WHERE OuterA1.PatientID = InnerA2.PatientID)

---DML-23.Recursive CTE-----
WITH AppointmentCTE AS
(
-- Anchor Member
SELECT AppointmentID, PatientID, Appointment_Date
FROM Appointments
WHERE AppointmentID = 1

UNION ALL

-- Recursive Member
SELECT A.AppointmentID, A.PatientID, A.Appointment_Date
FROM Appointments AS A JOIN AppointmentCTE AS C
ON A.AppointmentID = C.AppointmentID + 1
)

SELECT *
FROM AppointmentCTE
ORDER BY AppointmentID;

---DML-24.MERGE---
MERGE Patients AS p
USING Patients_Source AS ps
ON p.PatientID = ps.PatientID

WHEN MATCHED THEN
UPDATE SET
p.First_Name = ps.First_Name,
p.Last_Name = ps.Last_Name,
p.DOB = ps.DOB,
p.Gender = ps.Gender,
p.Mobile_No = ps.Mobile_No

WHEN NOT MATCHED BY TARGET THEN
INSERT (PatientID, First_Name, Last_Name, DOB, Gender, Mobile_No)
VALUES (ps.PatientID, ps.First_Name, ps.Last_Name, ps.DOB, ps.Gender, ps.Mobile_No);


---DML-25.INSERT----
INSERT INTO Patients
VALUES (25,'Hasan','Ali','1995-05-10','M','01712345670')

---DML-26.DELETE----
DELETE FROM Patients WHERE PatientID=25

---DML-27.CASE-----
SELECT Bill_ID, Amount,
CASE
WHEN Amount > 5000 THEN 'High Bill'
WHEN Amount > 2000 THEN 'Medium Bill'
ELSE 'Low Bill'
END AS BillCategory
FROM Billing

---DML-28.SEARCH CASE---
SELECT PatientID, Gender,
CASE Gender
WHEN 'M' THEN 'Male'
WHEN 'F' THEN 'Female'
END AS GenderType
FROM Patients

---DML-29.IIF functions---
SELECT Bill_ID,
IIF(Amount > 3000, 'Expensive', 'Cheap') AS BillType
FROM Billing

---DML-30.CHOOSE---
SELECT CHOOSE(2,'Cardiology','Neurology','Orthopedic')

---DML-31.COALESCE FUNCTION---
SELECT Appointment_Date, COALESCE(Appointment_Date, '1900-01-01') AS NewDate FROM Appointments 

---DML-32.ISNULL FUNCTION----
SELECT Appointment_Date, ISNULL(Appointment_Date, '1900-01-01') AS NewDate FROM Appointments 

---DML-33.GROUPING---
SELECT 
CASE WHEN GROUPING(First_Name)=1 THEN 'ALL'
ELSE First_Name END AS First_Name,
CASE WHEN GROUPING(Last_Name)=1 THEN 'ALL'
ELSE Last_Name END AS Last_Name,
COUNT(*) AS QTY FROM Patients
WHERE Last_Name IN('Akter','Uddin')
GROUP BY First_Name,Last_Name WITH ROLLUP
ORDER BY  First_Name DESC,Last_Name DESC

---DML-34.Ranking Functions----
SELECT PatientID, Amount,
ROW_NUMBER() OVER(ORDER BY Amount DESC) AS RowNum FROM Billing

---DML-35.Ranking Functions----
SELECT PatientID, Amount,RANK() OVER(ORDER BY Amount DESC) AS RankNum FROM Billing

---DML-36.Ranking Functions----
SELECT PatientID, Amount,DENSE_RANK() OVER(ORDER BY Amount DESC) AS DenseRank FROM Billing

---DML-37.Ranking Functions----
SELECT PatientID, Amount,NTILE(4) OVER(ORDER BY Amount DESC) AS Quartile FROM Billing

---DML-38.Analytic functions----
SELECT PatientID,Amount,
FIRST_VALUE(Amount) OVER (PARTITION BY PatientID ORDER BY PatientID) AS FirstValue FROM Billing

---DML-39.Analytic functions----
SELECT PatientID,Amount,
LAST_VALUE(Amount) OVER (PARTITION BY PatientID ORDER BY PatientID) AS LastValue FROM Billing

---DML-40.Analytic functions----
SELECT PatientID,Amount,
LEAD(Amount) OVER (PARTITION BY PatientID ORDER BY PatientID) AS PreviousValue FROM Billing

---DML-41.Analytic functions----
SELECT PatientID,Amount,
LAG(Amount) OVER (PARTITION BY PatientID ORDER BY PatientID) AS NextValue FROM Billing

---DML-42.Analytic functions----
SELECT PatientID,Amount,
PERCENT_RANK() OVER (PARTITION BY PatientID ORDER BY Amount) AS PercentRank FROM Billing

---DML-43.Analytic functions----
SELECT PatientID,Amount,
CUME_DIST() OVER (PARTITION BY PatientID ORDER BY Amount) AS CUMEbillAmount FROM Billing

---DML-44.Analytic functions----
SELECT PatientID,Amount,
PERCENTILE_CONT(.5) WITHIN GROUP (ORDER BY Amount DESC) OVER (PARTITION BY PatientID) AS PERCENTILECOUNT FROM Billing

---DML-45.Analytic functions----
SELECT PatientID,Amount,
PERCENTILE_DISC(.5) WITHIN GROUP (ORDER BY Amount DESC) OVER (PARTITION BY PatientID) AS PERCENTILEDISC FROM Billing

---DML-46.DATEDIFF, GETDATE, DATEADD - Difference and Addition System Functions---
SELECT 
PatientID,
DOB,
DATEDIFF(YEAR, DOB, GETDATE()) AS Age,
DATEADD(YEAR, 1, DOB) AS NextBirthdayYear
FROM Patients;

---DML-47.DATEPART, DATENAME, DAY, MONTH, YEAR - Extraction System Functions---
SELECT 
AppointmentID,
Appointment_Date,
DATEPART(YEAR, Appointment_Date) AS YearPart,
DATENAME(MONTH, Appointment_Date) AS MonthName,
DAY(Appointment_Date) AS DayOnly,
MONTH(Appointment_Date) AS MonthOnly,
YEAR(Appointment_Date) AS YearOnly
FROM Appointments;

---DML-48.Compound Join---
SELECT *
FROM Appointments A
JOIN Billing B
ON A.PatientID = B.PatientID
AND B.PaymentStatus = 'Paid';

---DML-49.Self Join---
SELECT 
P1.First_Name AS Patient1,
P2.First_Name AS Patient2,
P1.Gender
FROM Patients P1
JOIN Patients P2
ON P1.Gender = P2.Gender
AND P1.PatientID <> P2.PatientID;

---DML-50.LEFT JOIN---
SELECT P.First_Name, B.Amount
FROM Patients P
LEFT JOIN Billing B
ON P.PatientID = B.PatientID;

---DML-51.RIGHT JOIN---
SELECT P.First_Name, B.Amount
FROM Patients P
RIGHT JOIN Billing B
ON P.PatientID = B.PatientID;

---DML-52.FULL JOIN---
SELECT P.First_Name, B.Amount
FROM Patients P
FULL JOIN Billing B
ON P.PatientID = B.PatientID;

---DML-53.CROSS JOIN---
SELECT P.First_Name, D.First_Name AS DoctorName
FROM Patients P
CROSS JOIN Doctors D;

---DML-54 UNION---
SELECT First_Name FROM Patients
UNION
SELECT First_Name FROM Doctors;

---DML-55.CURSOR---
DECLARE @PatientID INT
DECLARE patient_cursor CURSOR FOR
SELECT PatientID FROM Patients
OPEN patient_cursor
FETCH NEXT FROM patient_cursor INTO @PatientID
WHILE @@FETCH_STATUS = 0
BEGIN
PRINT 'Patient ID: ' + CAST(@PatientID AS VARCHAR)
FETCH NEXT FROM patient_cursor INTO @PatientID
END
CLOSE patient_cursor
DEALLOCATE patient_cursor

---DML-56.Next Value of Sequence---
CREATE SEQUENCE Seq_Test START WITH 1 INCREMENT BY 1
SELECT NEXT VALUE FOR Seq_Test AS NextValue

---DML-57.Current Value of Sequence---
SELECT current_value
FROM sys.sequences
WHERE name = 'Seq_Test'

---DML-58.Update through View---
UPDATE vw_Patient_Billing
SET Amount = 3000
WHERE PatientID = 1;
GO
---DML-59.Delete through View---
DELETE FROM vw_Patient_Billing
WHERE PatientID = 1;

---DML-60.Catalog View---
SELECT * FROM sys.views

---DML-61.Justification of Stored Procedure (Insert/Update/Delete)---
-----justify---

-------------------- INSERT ------------------
DECLARE @OutputResult VARCHAR(50)
EXEC sp_ManageBilling 
    @Action = 'INSERT',
    @BillID = 40,
    @PatientID = 1,
    @Amount = 2000.00,
    @Status = 'Paid',
    @Result = @OutputResult OUTPUT
PRINT @OutputResult
GO
-------------------- UPDATE ------------------
DECLARE @OutputResult VARCHAR(50)

EXEC sp_ManageBilling 
    @Action = 'UPDATE',
    @BillID = 40,
    @PatientID = 1,
    @Amount = 3000.00,
    @Status = 'Unpaid',
    @Result = @OutputResult OUTPUT
PRINT @OutputResult
GO
-------------------- DELETE ------------------
DECLARE @OutputResult VARCHAR(50)
EXEC sp_ManageBilling 
    @Action = 'DELETE',
    @BillID = 40,
    @PatientID = 1,
    @Amount = 0,
    @Status = '',
    @Result = @OutputResult OUTPUT
PRINT @OutputResult
GO

---DML-62.@@IDENTITY,@@ROWCOUNT----
INSERT INTO Patients
VALUES (30,'Test','User','2000-01-01','M','017000000')
SELECT @@IDENTITY AS LastID
SELECT @@ROWCOUNT AS RowsInserted

---DML-63.Transaction with @@IDENTITY & @@ROWCOUNT---
BEGIN TRANSACTION
INSERT INTO Billing
VALUES (30,1,2000,'Pending')
SELECT @@IDENTITY
SELECT @@ROWCOUNT
COMMIT TRANSACTION
GO

---DML-64.Transaction with Error Handling---
BEGIN TRY
BEGIN TRANSACTION
INSERT INTO Billing
VALUES (31,1,5000,'Paid')
COMMIT TRANSACTION
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
PRINT 'Error Occurred'
END CATCH
GO

---DML-65.Aggregate Function Queries---
SELECT COUNT(*) AS Total_Patients
FROM Patients
SELECT SUM(Amount) AS Total_Revenue
FROM Billing
SELECT AVG(Amount) AS Average_Bill
FROM Billing
SELECT MAX(Amount) AS Highest_Bill
FROM Billing
SELECT MIN(Amount) AS Lowest_Bill
FROM Billing

---DML-66.Multi-table INNER JOIN---
SELECT P.PatientID AS [Patient ID],P.First_Name + ' ' + P.Last_Name AS [Patient Name],D.First_Name + ' ' + D.Last_Name AS [Doctor Name],
D.Specialty,A.Appointment_Date AS [Appointment Date],A.Appointment_Time AS [Time],B.Amount,B.PaymentStatus
FROM Patients P 
JOIN Appointments A ON P.PatientID = A.PatientID
JOIN Doctors D ON A.DoctorID = D.DoctorID
JOIN Billing B ON P.PatientID = B.PatientID
ORDER BY P.PatientID

---DML-67.Justify Encrypted View---
--justify--
SELECT * FROM vw_PatientBilling
EXEC sp_helptext vw_PatientBilling
GO

---DML-68.Justify Schema Binding View---
--justify--
SELECT * FROM vw_DoctorAppointments
EXEC sp_helptext vw_DoctorAppointments
GO

---DML-69.Justify View with Encryption + Schema Binding---
---justify---
SELECT * FROM vw_PatientBilling
EXEC sp_helptext vw_PatientBilling
GO

---DML-70.Justification of Procedure WITH CHECK OPTION---
--justify--
EXEC sp_DeletePatient 101
EXEC sp_DeletePatient 27
EXEC sp_helptext sp_DeletePatient

---DML-71.Justification of Procedure Without error checking---  
EXEC sp_DeleteBill 21

---DML-72.Justify Procedure with encryption---
--justify--
EXEC sp_helptext sp_ShowPatients

---DML-73.Justify Procedure with recompile---
--justify--
EXEC sp_helptext sp_PatientBills

---DML-74.Justification of Procedure with Transaction---
---justify--
EXEC sp_InsertBilling 25, 25, 500.00, 'Paid'
EXEC sp_helptext sp_InsertBilling

---DML-75.Justification Procedure Without Transaction---
---justify---
EXEC sp_InsertPatient 27, 'Fardin', 'Ahasan', '1999-07-23','M','01701740998'
EXEC sp_helptext sp_InsertPatient

---DML-76.Justify all kinds of TRIGGER
-----justify----
UPDATE Patients SET First_Name = 'UpdatedName' WHERE PatientID = 1
DELETE FROM Patients WHERE PatientID = 2

---justify---
INSERT INTO Billing VALUES (50, 1, 4000.00, 'Paid')

---DML-77.Justifying Function---
----justify Scalar---
SELECT dbo.fn_TotalBill(1) AS TotalBill
SELECT dbo.fn_TotalBill(2) AS TotalBill
SELECT dbo.fn_TotalBill(100) AS TotalBill
GO
---justify Table Valued --
SELECT * FROM dbo.fn_PatientBills(1)
GO
----justify Multi Statement---
SELECT * FROM dbo.fn_BillSummary(1)
GO

---DML-78.Justification of Procedure Required Parameter and Procedure Optional Parameter---
EXEC GetPatientBilling 2
EXEC GetBillingOptional
EXEC GetBillingOptional 'Paid'











