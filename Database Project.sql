Create Database HealthcareAnalytics;
USE HealthcareAnalytics;
CREATE TABLE HealthcareAnalytics.Patient (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    DOB DATE,
    Gender ENUM('Male', 'Female', 'Other'),
    Contact VARCHAR(15),
    Address TEXT,
    EmergencyContact VARCHAR(15),
    BloodType VARCHAR(5)
);

CREATE TABLE HealthcareAnalytics.Department (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE HealthcareAnalytics.Specialization (
    SpecializationID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100)
);
CREATE TABLE Doctor (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Gender ENUM('Male', 'Female', 'Other'),
    Contact VARCHAR(15),
    SpecializationID INT,
    DepartmentID INT,
    FOREIGN KEY (SpecializationID) REFERENCES Specialization(SpecializationID),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Appointment (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATETIME,
    Status VARCHAR(50),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Diagnosis (
    DiagnosisID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID INT,
    Description TEXT,
    DiagnosisDate DATE,
    FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID)
);

CREATE TABLE Treatment (
    TreatmentID INT AUTO_INCREMENT PRIMARY KEY,
    DiagnosisID INT,
    TreatmentDetails TEXT,
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (DiagnosisID) REFERENCES Diagnosis(DiagnosisID)
);

CREATE TABLE Supplier (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Contact VARCHAR(15),
    Address TEXT
);

CREATE TABLE Medication (
    MedicationID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Type VARCHAR(50),
    SupplierID INT,
	FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

CREATE TABLE Prescription (
    PrescriptionID INT AUTO_INCREMENT PRIMARY KEY,
    TreatmentID INT,
    MedicationID INT,
    Dosage VARCHAR(50),
    Duration VARCHAR(50),
    FOREIGN KEY (TreatmentID) REFERENCES Treatment(TreatmentID),
    FOREIGN KEY (MedicationID) REFERENCES Medication(MedicationID)
);

CREATE TABLE LabTest (
    TestID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    TestName VARCHAR(100),
    Result TEXT,
    TestDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Room (
    RoomID INT AUTO_INCREMENT PRIMARY KEY,
    RoomNumber VARCHAR(10),
    Type VARCHAR(50),
    Availability BOOLEAN
);

CREATE TABLE Admission (
    AdmissionID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    RoomID INT,
    AdmissionDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
);
CREATE TABLE Discharge (
    DischargeID INT AUTO_INCREMENT PRIMARY KEY,
    AdmissionID INT,
    DischargeDate DATE,
    Summary TEXT,
    FOREIGN KEY (AdmissionID) REFERENCES Admission(AdmissionID)
);

CREATE TABLE Bed (
    BedID INT AUTO_INCREMENT PRIMARY KEY,
    RoomID INT,
    BedNumber VARCHAR(10),
    Status VARCHAR(20),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
);

CREATE TABLE Nurse (
    NurseID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Gender ENUM('Male', 'Female', 'Other'),
    Contact VARCHAR(15),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Shift (
    ShiftID INT AUTO_INCREMENT PRIMARY KEY,
    NurseID INT,
    StartTime TIME,
    EndTime TIME,
    ShiftDate DATE,
    FOREIGN KEY (NurseID) REFERENCES Nurse(NurseID)
);

CREATE TABLE MedicalRecord (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    Details TEXT,
    RecordDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

CREATE TABLE Payment (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    Mode VARCHAR(50),
    Status VARCHAR(50),
    TransactionDate DATE
);

CREATE TABLE Billing (
    BillID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    Amount DECIMAL(10,2),
    BillDate DATE,
    PaymentID INT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (PaymentID) REFERENCES Payment(PaymentID)
);

CREATE TABLE Insurance (
    InsuranceID INT AUTO_INCREMENT PRIMARY KEY,
    CompanyName VARCHAR(100),
    PolicyNumber VARCHAR(50),
    CoverageDetails TEXT
);

CREATE TABLE PatientInsurance (
    PatientID INT,
    InsuranceID INT,
    PRIMARY KEY (PatientID, InsuranceID),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (InsuranceID) REFERENCES Insurance(InsuranceID)
);

CREATE TABLE Equipment (
    EquipmentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    PurchaseDate DATE,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

CREATE TABLE Emergency (
    EmergencyID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    ArrivalTime DATETIME,
    SeverityLevel VARCHAR(50),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

CREATE TABLE Feedback (
    FeedbackID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    Rating INT,
    Comments TEXT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

INSERT INTO HealthcareAnalytics.Department (Name, Location) VALUES
('Cardiology', 'Building A'),
('Neurology', 'Building B'),
('Oncology', 'Building C'),
('Pediatrics', 'Building D');


INSERT INTO HealthcareAnalytics.Specialization (Name) VALUES
('Cardiologist'),
('Neurologist'),
('Oncologist'),
('Pediatrician');

INSERT INTO HealthcareAnalytics.Patient (Name, DOB, Gender, Contact, Address, EmergencyContact, BloodType)
VALUES 
('Ali Khan', '1990-04-15', 'Male', '03001234567', 'Multan, Pakistan', '03111234567', 'A+'),
('Sara Malik', '1985-08-22', 'Female', '03211234567', 'Lahore, Pakistan', '03021234567', 'B+'),
('Ahmed Raza', '1992-01-10', 'Male', '03451234567', 'Islamabad, Pakistan', '03331234567', 'O-');



select *from HealthcareAnalytics.Patient;

INSERT INTO Doctor (Name, Gender, Contact, SpecializationID, DepartmentID)
VALUES 
('Dr. Ayesha Siddiq', 'Female', '03011234567', 1, 1),
('Dr. Farhan Ali', 'Male', '03111234567',2,2),
('Dr. Sana Tariq', 'Female', '03211234567',3,3);
Select *from Doctor ;

INSERT INTO Supplier (Name, Contact, Address)
VALUES 
('MediPlus Pharma', '03001231234','Town 3'),
('HealthCare Supplies Ltd.', '03111231234','town 4'),
('Alpha Medical Store', '03211231234','Town 5');
Select *from Supplier;

INSERT INTO Medication (Name, Type)
VALUES 
('Paracetamol', 'Tablet'),
('Amoxicillin', 'Capsule'),
('Cetirizine', 'Syrup');
Select *from Medication;
INSERT INTO Appointment (PatientID, DoctorID, AppointmentDate, Status)
VALUES 
(1, 1, '2025-06-03 09:00:00', 'Scheduled'),
(2, 2, '2025-06-03 10:00:00', 'Completed'),
(3, 1, '2025-06-03 11:00:00', 'Cancelled');

select *from Appointment;

SELECT Name, DOB
FROM Patient
ORDER BY DOB DESC;  

SELECT DoctorID FROM Doctor WHERE Name = 'Dr. Sana Tariq';
DELETE FROM Doctor WHERE DoctorID = 3;


SELECT d.Name, a.AppointmentID, a.Status
FROM Doctor d
JOIN Appointment a ON d.DoctorID = a.DoctorID;

DELIMITER $$

CREATE TRIGGER BeforeInsertPatient
BEFORE INSERT ON Patient
FOR EACH ROW
BEGIN
  IF NEW.Contact IS NULL OR NEW.Contact = '' THEN
    SET NEW.Contact = '00000000000';
  END IF;
END$$

DELIMITER ;
SHOW TRIGGERS FROM HealthcareAnalytics;

INSERT INTO Patient (Name, DOB, Gender, Address, EmergencyContact, BloodType)
VALUES ('Omert', '2000-01-01', 'Male', 'Somewhere', '03001234567', 'B+');
SELECT * FROM Patient ORDER BY PatientID DESC LIMIT 1;




