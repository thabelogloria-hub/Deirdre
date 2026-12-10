USE Sunrise_Clinic;

CREATE TABLE Patient (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Date_Of_Birth DATE,
    Contact_Number VARCHAR(15),
    Address VARCHAR(255)
);

CREATE TABLE Doctor (
    Doctor_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Specialisation VARCHAR(100),
    Contact_Number VARCHAR(15)
);

CREATE TABLE Appointment (
    Appointment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Appointment_Date DATE,
    Appointment_Time TIME,
    Status VARCHAR(30),
    Patient_ID INT,
    Doctor_ID INT,
    
    FOREIGN KEY (Patient_ID)
    REFERENCES Patient(Patient_ID),

    FOREIGN KEY (Doctor_ID)
    REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Medical_Record (
    Record_ID INT AUTO_INCREMENT PRIMARY KEY,
    Diagnosis VARCHAR(255),
    Treatment VARCHAR(255),
    Prescription VARCHAR(255),
    Visit_Date DATE,

    Patient_ID INT,
    Doctor_ID INT,

    FOREIGN KEY (Patient_ID)
    REFERENCES Patient(Patient_ID),

    FOREIGN KEY (Doctor_ID)
    REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Role (
    Role_ID INT AUTO_INCREMENT PRIMARY KEY,
    Role_Name VARCHAR(50)
);

CREATE TABLE User (
    User_ID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) UNIQUE,
    Password VARCHAR(255),
    Role_ID INT,

    FOREIGN KEY (Role_ID)
    REFERENCES Role(Role_ID)
);

CREATE TABLE Notification (
    Notify_ID INT AUTO_INCREMENT PRIMARY KEY,
    Message TEXT,
    Date_Sent DATETIME,
    Patient_ID INT,
    Appointment_ID INT,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID)
);

INSERT INTO Patient
(First_Name, Last_Name, Date_Of_Birth, Contact_Number, Address)

VALUES('Gloria','Rathogwa','1990-11-11','0603527001','Clayville');
