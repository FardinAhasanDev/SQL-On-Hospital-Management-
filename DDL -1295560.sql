
--DDL-1.Create a 3NF Database--

USE master
GO

IF DB_ID('Hospital_DB') IS NOT NULL
DROP DATABASE Hospital_DB
GO
CREATE DATABASE Hospital_DB
ON(
 Name = 'Hospital_DB_Data_1',
 FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.FSQLSERVER\MSSQL\DATA\Hospital_DB_Data_1.mdf',
 SIZE = 25mb,
 maxsize = 100mb,
 FILEGROWTH = 5%
)
LOG ON(
 Name = 'Hospital_DB_Log_1',
 FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.FSQLSERVER\MSSQL\DATA\Hospital_DB_Log_1.ldf',
 SIZE = 2mb,
 maxsize = 50mb,
 FILEGROWTH = 1mb
)

USE Hospital_DB
GO


--DDL-2.Patients Table--
CREATE TABLE Patients
(
PatientID INT NOT NULL PRIMARY KEY,
First_Name VARCHAR(20) NOT NULL,
Last_Name VARCHAR(20) NOT NULL,
DOB DATE NOT NULL,
Gender CHAR(1),
Mobile_No VARCHAR(50)
)


---Dortor Table---
CREATE TABLE Doctors
(
DoctorID INT NOT NULL  PRIMARY KEY,
First_Name VARCHAR(20) NOT NULL,
Last_Name VARCHAR(20) NOT NULL,
Specialty VARCHAR(50) NOT NULL
)


---Appointment Table---
CREATE TABLE Appointments
(
AppointmentID INT NOT NULL PRIMARY KEY,
DoctorID INT NOT NULL,
PatientID INT NOT NULL,
Appointment_Date DATE NOT NULL,
Appointment_Time TIME NOT NULL,
Description TEXT NULL,
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
)


---Test_Report Table---
CREATE TABLE Test_Report
(
TestID INT NOT NULL PRIMARY KEY,
PatientID INT NOT NULL,
TestType TEXT NOT NULL,
Result TEXT NOT NULL,
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
)


---Billing Table---
CREATE TABLE Billing
(
Bill_ID INT NOT NULL PRIMARY KEY,
PatientID INT NOT NULL,
Amount DECIMAL(10,2),
PaymentStatus VARCHAR(50),
FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
)

---DDL-03. TRUNCATE TABLE---
TRUNCATE TABLE Patients_Source
GO

---DDL-04.Source Table for MERGE---
CREATE TABLE Patients_Source
(
PatientID INT,
First_Name VARCHAR(20),
Last_Name VARCHAR(20),
DOB DATE,
Gender CHAR(1),
Mobile_No VARCHAR(50)
)


---DDL-05.Encrypted View---
GO
CREATE VIEW vw_PatientBilling
WITH ENCRYPTION
AS
SELECT P.PatientID, P.First_Name, B.Amount, B.PaymentStatus
FROM Patients P JOIN Billing B ON P.PatientID = B.PatientID
GO

---DDL-6.Schema Binding View---
GO
CREATE VIEW dbo.vw_DoctorAppointments
WITH SCHEMABINDING
AS
SELECT A.AppointmentID, A.DoctorID, A.PatientID, A.Appointment_Date
FROM dbo.Appointments A
GO

---DDL-7.View with Encryption + Schema Binding--
CREATE VIEW vw_PatientBilling
WITH SCHEMABINDING, ENCRYPTION
AS
SELECT 
p.PatientID,
p.First_Name,
p.Last_Name,
b.Amount,
b.PaymentStatus
FROM dbo.Patients p
JOIN dbo.Billing b
ON p.PatientID = b.PatientID;
GO

---DDL-8.ALTER VIEW---
ALTER VIEW vw_Patient_Billing
AS
SELECT PatientID, Amount
FROM Billing;
GO

---DDL-9.CREATE View---
CREATE VIEW vw_Patient_Billing
AS
SELECT PatientID, Amount, PaymentStatus
FROM Billing;
GO

---DDL-10.ALTER Updatable View---  
ALTER VIEW vw_Patient_Billing
AS
SELECT PatientID, Amount, PaymentStatus
FROM Billing
WHERE Amount > 1000;
GO

---DDL-11.View WITH CHECK OPTION---
CREATE VIEW vw_PaidBills
AS
SELECT * FROM Billing
WHERE PaymentStatus = 'Paid'
WITH CHECK OPTION;
GO

---DDL-12.CREATE SEQUENCE---
CREATE SEQUENCE Seq_BillID
START WITH 21
INCREMENT BY 1;
GO

---DDL-13.TABLE using SEQUENCE---
CREATE TABLE Billing_New
(Bill_ID INT PRIMARY KEY DEFAULT NEXT VALUE FOR Seq_BillID,
PatientID INT,Amount DECIMAL(10,2),PaymentStatus VARCHAR(50));
GO

---DDL-14.ALTER SEQUENCE---
ALTER SEQUENCE Seq_BillID
RESTART WITH 50;
GO

---DDL-15.DROP SEQUENCE---
DROP SEQUENCE Seq_BillID;
GO

---DDL-16.Encrypted Procedure---
GO
CREATE PROCEDURE sp_ShowPatients
WITH ENCRYPTION
AS
BEGIN
SELECT * FROM Patients
END
GO

---DDL-17.Procedure with RECOMPILE---
GO
CREATE PROCEDURE sp_PatientBills
@PatientID INT
WITH RECOMPILE
AS
BEGIN
SELECT * FROM Billing
WHERE PatientID = @PatientID
END
GO

---DDL-18.Procedure (Required Parameter)---
CREATE PROCEDURE GetPatientBilling
@PatientID INT
AS
BEGIN
SELECT * FROM Billing
WHERE PatientID = @PatientID;
END
GO


---DDL-19.Procedure (Optional Parameter)---
CREATE PROCEDURE GetBillingOptional
@Status VARCHAR(50) = NULL
AS
BEGIN
SELECT * FROM Billing
WHERE PaymentStatus = ISNULL(@Status, PaymentStatus);
END
GO

---DDL-20.Procedure using THROW---
CREATE PROCEDURE CheckAmount
@Amount DECIMAL(10,2)
AS
BEGIN
IF @Amount < 0
THROW 50001, 'Amount cannot be negative', 1
SELECT 'Valid Amount' AS Message;
END
GO

---DDL-21.Procedure with Transaction---
GO
CREATE PROCEDURE sp_InsertBilling
@BillID INT,
@PatientID INT,
@Amount DECIMAL(10,2),
@Status VARCHAR(50)
AS
BEGIN
BEGIN TRANSACTION
INSERT INTO Billing
VALUES(@BillID,@PatientID,@Amount,@Status)
COMMIT TRANSACTION
END
GO

---22.Procedure Without Transaction---
GO
CREATE PROCEDURE sp_InsertPatient
@ID INT,
@FName VARCHAR(20),
@LName VARCHAR(20),
@DOB DATE,
@Gender CHAR(1),
@Mobile VARCHAR(20)
AS
BEGIN
INSERT INTO Patients
VALUES(@ID,@FName,@LName,@DOB,@Gender,@Mobile)
END
GO

---23.Procedure With error checking---
GO
CREATE PROCEDURE sp_DeletePatient
@PatientID INT
AS
BEGIN
IF EXISTS (SELECT * FROM Patients WHERE PatientID=@PatientID)
BEGIN
DELETE FROM Patients WHERE PatientID=@PatientID
PRINT 'Patient Deleted'
END
ELSE
PRINT 'Patient Not Found'
END
GO


---24.Procedure Without error checking---
GO
CREATE PROCEDURE sp_DeleteBill
@BillID INT
AS
BEGIN
DELETE FROM Billing
WHERE Bill_ID=@BillID
END
GO


---25.Create Login---
CREATE LOGIN HospitalUser
WITH PASSWORD = 'Password@123'
GO

---26.ALTER Login---
ALTER LOGIN HospitalUser
WITH PASSWORD='NewPassword@123'
GO

---27.DROP Login---
DROP LOGIN HospitalUser

---28.GRANT Permission---
GRANT SELECT ON Patients TO HospitalUser

---29.REVOKE Permission---
REVOKE SELECT ON Patients FROM HospitalUser

---30.Stored Procedure (Insert/Update/Delete)---
GO
CREATE PROCEDURE sp_ManageBilling
@Action VARCHAR(10),
@BillID INT,
@PatientID INT,
@Amount DECIMAL(10,2),
@Status VARCHAR(50),
@Result VARCHAR(50) OUTPUT
AS
BEGIN
BEGIN TRANSACTION
IF @Action='INSERT'
BEGIN
INSERT INTO Billing VALUES(@BillID,@PatientID,@Amount,@Status)
SET @Result='Inserted'
END
IF @Action='UPDATE'
BEGIN
UPDATE Billing
SET Amount=@Amount, PaymentStatus=@Status
WHERE Bill_ID=@BillID
SET @Result='Updated'
END
IF @Action='DELETE'
BEGIN
DELETE FROM Billing
WHERE Bill_ID=@BillID
SET @Result='Deleted'
END
COMMIT TRANSACTION
RETURN 0
END
GO


---31.Scalar Function---
CREATE FUNCTION fn_TotalBill
(
@PatientID INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
DECLARE @Total DECIMAL(10,2)
SELECT @Total = SUM(Amount)
FROM Billing
WHERE PatientID=@PatientID
RETURN @Total
END
GO



---32.Table Valued Function---
CREATE FUNCTION fn_PatientBills
(
@PatientID INT
)
RETURNS TABLE
AS
RETURN
(SELECT * FROM Billing
WHERE PatientID=@PatientID)
GO



---33.Multi Statement Table Valued Functio---
CREATE FUNCTION fn_BillSummary
(@PatientID INT)
RETURNS @Result TABLE
(PatientID INT,TotalAmount DECIMAL(10,2))
AS
BEGIN
INSERT INTO @Result
SELECT PatientID, SUM(Amount)
FROM Billing
WHERE PatientID=@PatientID
GROUP BY PatientID
RETURN
END




---34.INSTEAD OF Trigger---
GO
CREATE TRIGGER trg_PreventMultiUpdate
ON Patients
INSTEAD OF UPDATE, DELETE
AS
BEGIN
IF (SELECT COUNT(*) FROM deleted) > 1
BEGIN
RAISERROR('Cannot update or delete multiple records at once',16,1)
ROLLBACK TRANSACTION
END
END
GO




---35.AFTER Trigger---
GO
CREATE TRIGGER trg_AfterInsertBilling
ON Billing
AFTER INSERT
AS
BEGIN
PRINT 'New Billing Record Inserted'
END
GO










