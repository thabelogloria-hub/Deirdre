# Sunrise Clinic Management System

## Project Description

The Sunrise Clinic Management System is a command-line application developed using Python and MySQL. The system allows clinic staff to manage patient information, schedule appointments, record vital signs, capture consultation details, manage doctor information, and generate patient reports.

The application demonstrates database integration using MySQL Connector for Python and applies CRUD (Create, Read, Update, Delete) operations to manage clinic data efficiently.

---

## Objectives

The primary objective of the system is to:

- Register and manage patient records.
- Schedule appointments for patients.
- Capture patient vitals.
- Record consultations and treatments.
- Manage doctor information.
- Generate patient reports.
- Demonstrate Python and MySQL database integration.

---

## Technologies Used

### Programming Language
- Python 3.x

### Database
- MySQL Server 8.x
- MySQL Workbench

### Python Library
- mysql-connector-python

### Development Environment
- Visual Studio Code (VS Code)

---

## System Modules

### 1. Register Patient

Allows clinic staff to register new patients by capturing:

- First Name
- Last Name
- Phone Number
- Address

Patient information is stored in the Patients table.

---

### 2. Book Appointment

Allows appointments to be booked for existing patients.

Details captured:

- Patient ID
- Appointment Date
- Appointment Time

Information is stored in the Appointments table.

---

### 3. Capture Vitals

Allows healthcare staff to record patient vital information:

- Blood Pressure
- Temperature
- Weight

Information is stored in the Vitals table.

---

### 4. Consultation

Records patient consultation information, including:

- Diagnosis
- Treatment

Information is stored in the Consultations table.

---

### 5. Generate Patient Report

Generates a comprehensive patient report displaying:

- Patient Details
- Appointment Information
- Vital Signs
- Consultation Records

The report is generated using SQL JOIN operations and database queries.

---

### 6. Update Patient

Allows modification of patient information such as:

- Phone Number
- Address

---

### 7. Delete Patient

Deletes a patient and all related records including:

- Appointments
- Vitals
- Consultations

This ensures database consistency.

---

### 8. Add Doctor

Allows clinic administrators to add doctor information.

Details captured:

- Doctor Name
- Speciality
- Contact Number

Information is stored in the Doctors table.

---

### 9. View Doctors

Displays all doctors currently stored in the database.

Information displayed:

- Doctor ID
- Doctor Name
- Speciality
- Contact Number

---

## Database Design

### Patients Table

| Field Name | Data Type |
|------------|-----------|
| Patient_ID | INT (PK) |
| First_Name | VARCHAR(50) |
| Last_Name | VARCHAR(50) |
| Phone | VARCHAR(20) |
| Address | VARCHAR(255) |

---

### Appointments Table

| Field Name | Data Type |
|------------|-----------|
| Appointment_ID | INT (PK) |
| Patient_ID | INT (FK) |
| Appointment_Date | DATE |
| Appointment_Time | TIME |

---

### Vitals Table

| Field Name | Data Type |
|------------|-----------|
| Vital_ID | INT (PK) |
| Patient_ID | INT (FK) |
| Blood_Pressure | VARCHAR(20) |
| Temperature | DECIMAL(4,1) |
| Weight | DECIMAL(5,2) |

---

### Consultations Table

| Field Name | Data Type |
|------------|-----------|
| Consultation_ID | INT (PK) |
| Patient_ID | INT (FK) |
| Diagnosis | TEXT |
| Treatment | TEXT |
| Consultation_Date | DATETIME |

---

### Doctors Table

| Field Name | Data Type |
|------------|-----------|
| Doctor_ID | INT (PK) |
| Doctor_Name | VARCHAR(100) |
| Speciality | VARCHAR(100) |
| Contact_Number | VARCHAR(20) |

---

## Installation Instructions

### Step 1: Install Python

Download and install Python:

https://www.python.org/downloads/

Verify installation:

```bash
python --version
```

---

### Step 2: Install MySQL Server and Workbench

Download:

https://dev.mysql.com/downloads/

Install:

- MySQL Server
- MySQL Workbench

---

### Step 3: Install Required Python Package

Open Terminal and run:

```bash
pip install mysql-connector-python
```

---

### Step 4: Create Database

```sql
CREATE DATABASE sunrise_clinic;
USE sunrise_clinic;
```

Create all required tables in MySQL Workbench.

---

### Step 5: Configure Database Connection

Update the connection details in the Python application:

```python
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="ThendoYanga@11",
    database="sunrise_clinic"
)
```

---

### Step 6: Run the Program

```bash
python sunrise_clinic.py
```

---

## Main Menu

```text
===== SUNRISE CLINIC MANAGEMENT SYSTEM =====

1. Register Patient
2. Book Appointment
3. Capture Vitals
4. Consultation
5. Generate Report
6. Update Patient
7. Delete Patient
8. Add Doctor
9. View Doctors
10. Exit
```

---

## Sample Workflow

1. Register a Patient.
2. Book an Appointment.
3. Capture Vitals.
4. Record Consultation.
5. Generate Patient Report.
6. Manage Doctor Information.

---

## Learning Outcomes Demonstrated

This project demonstrates:

- Python Programming
- Functions and Modular Design
- User Input Validation
- MySQL Database Connectivity
- SQL Queries
- CRUD Operations
- Database Relationships
- SQL Joins
- Report Generation
- Data Management

---

## Future Enhancements

Possible future improvements include:

- User Login and Authentication
- Password Encryption
- Search Patient Functionality
- Doctor Appointment Allocation
- Medical History Tracking
- PDF Report Generation
- Graphical User Interface (GUI)
- Email Appointment Notifications
- Online Appointment Booking

---

## Author

**Gloria Thabelo Rathogwa**
Python and MySQL Database Project
Sunrise Clinic Management System