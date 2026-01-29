-- Create Database
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- Patient Table
CREATE TABLE Patient (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Gender CHAR(1),
    Phone VARCHAR(15),
    Address VARCHAR(100)
);

-- Doctor Table
CREATE TABLE Doctor (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50),
    Specialization VARCHAR(50),
    Phone VARCHAR(15)
);

-- Appointment Table
CREATE TABLE Appointment (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- Medical Record Table
CREATE TABLE MedicalRecord (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID INT,
    Diagnosis VARCHAR(100),
    Treatment VARCHAR(100),
    RecordDate DATE,
    FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID)
);

-- Medicine Table
CREATE TABLE Medicine (
    MedicineID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50),
    Cost DECIMAL(8,2)
);

-- Prescription Table
CREATE TABLE Prescription (
    RecordID INT,
    MedicineID INT,
    Dosage VARCHAR(50),
    PRIMARY KEY (RecordID, MedicineID),
    FOREIGN KEY (RecordID) REFERENCES MedicalRecord(RecordID),
    FOREIGN KEY (MedicineID) REFERENCES Medicine(MedicineID)
);

-- Lab Test Table
CREATE TABLE LabTest (
    TestID INT AUTO_INCREMENT PRIMARY KEY,
    TestName VARCHAR(50),
    Cost DECIMAL(8,2)
);

-- Patient Lab Table
CREATE TABLE PatientLab (
    ReportID INT AUTO_INCREMENT PRIMARY KEY,
    RecordID INT,
    TestID INT,
    Result VARCHAR(50),
    FOREIGN KEY (RecordID) REFERENCES MedicalRecord(RecordID),
    FOREIGN KEY (TestID) REFERENCES LabTest(TestID)
);

-- Room Table
CREATE TABLE Room (
    RoomID INT AUTO_INCREMENT PRIMARY KEY,
    RoomType VARCHAR(20),
    CostPerDay DECIMAL(8,2),
    Availability VARCHAR(10)
);

-- Inpatient Table
CREATE TABLE Inpatient (
    AdmissionID INT AUTO_INCREMENT PRIMARY KEY,
    RecordID INT,
    RoomID INT,
    AdmissionDate DATE,
    DischargeDate DATE,
    FOREIGN KEY (RecordID) REFERENCES MedicalRecord(RecordID),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
);

-- Bill Table
CREATE TABLE Bill (
    BillID INT AUTO_INCREMENT PRIMARY KEY,
    RecordID INT,
    TotalAmount DECIMAL(10,2),
    BillDate DATE,
    FOREIGN KEY (RecordID) REFERENCES MedicalRecord(RecordID)
);
