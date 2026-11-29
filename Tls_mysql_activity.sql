CREATE DATABASE HospitalDB;
USE HospitalDB;

-- 1. Table-ka Koowaad: Bukaannada (Primary Key)
CREATE TABLE Patients (
    PatientID int primary key auto_increment,
    PatientName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Phone VARCHAR(20)
);

-- 2. Gelinta 20 Bukaan
INSERT INTO Patients
(PatientName, Age, Gender, Phone)
VALUES
('Cabdiqaadir Maxamed', 35, 'Male', '0634111111'),
('Safiya Cabdillaahi', 28, 'Female', '0634111112'),
('Maxamuud Faarax', 42, 'Male', '0634111113'),
('Caasha Ibraahim', 31, 'Female', '0634111114'),
('Khaalid Xasan', 25, 'Male', '0634111115'),
('Najax Cumar', 29, 'Female', '0634111116'),
('Siciid Axmed', 50, 'Male', '0634111117'),
('Raxma Yuusuf', 22, 'Female', '0634111118'),
('Cabdirisaaq Jaamac', 38, 'Male', '0634111119'),
('Xaliimo Cali', 45, 'Female', '0634111120'),
('Mustafe Nuur', 33, 'Male', '0634111121'),
('Fardowsa Cabdi', 27, 'Female', '0634111122'),
('Bashiir Maxamuud', 40, 'Male', '0634111123'),
('Idil Xuseen', 24, 'Female', '0634111124'),
('Cabdinaasir Aadan', 36, 'Male', '0634111125'),
('Zamzam Ismaaciil', 30, 'Female', '0634111126'),
('Mukhtaar Cabdi', 48, 'Male', '0634111127'),
('Sucaad Axmed', 26, 'Female', '0634111128'),
('Yaasiin Cismaan', 39, 'Male', '0634111129'),
('Amal Maxamed', 21, 'Female', '0634111130');

-- 3. Table-ka Labaad: Qaybaha Caafimaadka (Foreign Key)
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY auto_increment,
    PatientID INT,
    DepartmentName VARCHAR(50),

    FOREIGN KEY (PatientID)
    REFERENCES Patients(PatientID)
);


-- 4. Gelinta Xogta Qaybaha (20-ka Bukaan mid kasta qaybta uu galay)
INSERT INTO Departments (PatientID, DepartmentName)
VALUES
(1, 'Dental'),
(2, 'General'),
(3, 'Cardiology'),
(4, 'Pediatrics'),
(5, 'Dental'),
(6, 'General'),
(7, 'Cardiology'),
(8, 'Dermatology'),
(9, 'General'),
(10, 'Cardiology'),
(11, 'Dental'),
(12, 'Dermatology'),
(13, 'General'),
(14, 'Pediatrics'),
(15, 'Cardiology'),
(16, 'Dental'),
(17, 'General'),
(18, 'Dermatology'),
(19, 'Cardiology'),
(20, 'General');

-- 5. Isku xirka labada Table (All Details)
SELECT
    Patients.PatientID,
    Patients.PatientName,
    Patients.Age,
    Patients.Gender,
    Departments.DepartmentName
FROM Patients
INNER JOIN Departments
ON Patients.PatientID = Departments.PatientID;

-- 6. Isku xirka Magaca iyo Qaybta oo keliya
SELECT
    Patients.PatientName,
    Departments.DepartmentName
FROM Patients
INNER JOIN Departments
ON Patients.PatientID = Departments.PatientID;

















-- -- 