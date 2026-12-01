<div align="center">

# 🏥 Hospital Management Database

### Microsoft SQL Server · T-SQL Case Study

A relational database project that models patients, doctors, appointments, test reports, and billing, with hands-on T-SQL examples for schema design, reporting, and data modification.

![SQL Server](https://img.shields.io/badge/Database-Microsoft%20SQL%20Server-CC2927)
![T-SQL](https://img.shields.io/badge/Language-T--SQL-00758F)
![SSMS](https://img.shields.io/badge/Tool-SQL%20Server%20Management%20Studio-512BD4)

[Overview](#-overview) · [Key Features](#-key-features) · [Database Design](#-database-design) · [Getting Started](#-getting-started) · [Case Study](Case_Study.pdf)

</div>

---

## 📖 Overview

**Hospital Management Database** is a SQL Server case study built around `Hospital_DB`. The schema links each appointment to a patient and a doctor and associates test reports and bills with the corresponding patient. The scripts use this model to demonstrate how to define database objects, load sample records, query related tables, and handle data changes.

## ✨ Key Features

| Area | Examples |
| --- | --- |
| **Relational design** | Primary and foreign keys connect patient, doctor, appointment, test report, and billing records. |
| **Reusable database objects** | Views with schema binding or `WITH CHECK OPTION`, parameterized stored procedures, scalar and table-valued functions, and sequences. |
| **Data modification** | `INSERT`, `UPDATE`, `DELETE`, and `MERGE` examples using hospital records and a patient staging table. |
| **Reporting and analytics** | Multi-table joins, subqueries, recursive CTEs, ranking and analytic functions, and grouped summaries with `ROLLUP`, `CUBE`, and `GROUPING SETS`. |
| **Transactions and triggers** | Transaction examples with `COMMIT`, `ROLLBACK`, and `TRY...CATCH`, plus `AFTER` and `INSTEAD OF` triggers. |

## 🗄️ Database Design

| Table | Purpose | References |
| --- | --- | --- |
| `Patients` | Stores patient details and contact information. | — |
| `Doctors` | Stores doctor names and specialties. | — |
| `Appointments` | Records appointment dates and times for a patient and doctor. | `Patients`, `Doctors` |
| `Test_Report` | Records a patient's test type and result. | `Patients` |
| `Billing` | Records bill amounts and payment status. | `Patients` |

## 📁 Project Files

| File | Contents |
| --- | --- |
| [Case_Study.pdf](Case_Study.pdf) | Project case study document. |
| [DDL -1295560.sql](DDL%20-1295560.sql) | Database and table definitions, plus examples of views, procedures, functions, sequences, and triggers. |
| [DML-1295560.sql](DML-1295560.sql) | Sample inserts, reporting queries, and data modification examples. |

## 🚀 Getting Started

You need a local Microsoft SQL Server instance and SQL Server Management Studio (SSMS).

```bash
git clone https://github.com/FardinAhasanDev/SQL-On-Hospital-Management-.git
cd SQL-On-Hospital-Management-
```

1. Connect to a local SQL Server instance in SSMS where `Hospital_DB` does not already exist. The original setup block drops an existing `Hospital_DB` and uses machine-specific file paths. In a new query window, use SQL Server's default file locations instead.

   ```sql
   CREATE DATABASE Hospital_DB;
   GO
   ```

2. Open the DDL script and select and execute `USE Hospital_DB` and the five core `CREATE TABLE` statements from `Patients` through `Billing`. Stop before `TRUNCATE TABLE Patients_Source`.
3. Open the DML script. Select and execute `USE Hospital_DB` and the initial sample inserts for the five core tables, stopping before the `DML-2.Basic Queries` section.
4. Run the example below in the `Hospital_DB` context to see appointment records joined with their patient and doctor names.
5. Explore the remaining examples one section at a time. Create the objects each example depends on first. Some DDL sections define alternative versions of the same view or demonstrate destructive statements.

### Example · Appointment schedule

```sql
SELECT
    a.Appointment_Date,
    a.Appointment_Time,
    CONCAT(p.First_Name, ' ', p.Last_Name) AS PatientName,
    CONCAT(d.First_Name, ' ', d.Last_Name) AS DoctorName,
    d.Specialty
FROM dbo.Appointments AS a
INNER JOIN dbo.Patients AS p ON p.PatientID = a.PatientID
INNER JOIN dbo.Doctors AS d ON d.DoctorID = a.DoctorID
ORDER BY a.Appointment_Date, a.Appointment_Time, a.AppointmentID;
```

## 👤 Author

**Fardin Ahasan** · [GitHub](https://github.com/FardinAhasanDev) · [Portfolio](https://fardindev.online)
