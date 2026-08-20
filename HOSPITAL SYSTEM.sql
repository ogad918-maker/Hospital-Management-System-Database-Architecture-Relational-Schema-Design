CREATE DATABASE HospitalDB;
USE HospitalDB;
-- HOSPITAL TABLE

CREATE TABLE Hospital (
    H_ID INT PRIMARY KEY AUTO_INCREMENT,
    H_Name VARCHAR(100),
    H_Address VARCHAR(255),
    City VARCHAR(100),
    Phone VARCHAR(20),
    Capacity INT
);
-- PATIENT TABLE

CREATE TABLE Patient (
    P_ID INT PRIMARY KEY AUTO_INCREMENT,
    p_Name VARCHAR(100),
    Gender VARCHAR(10),
    Date_of_Birth DATE,
    Phone VARCHAR(20),
    Insurance_NO VARCHAR(50),
    P_Address VARCHAR(255)
);
-- DEPARTMENT TABLE

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_Name VARCHAR(100),
    Location VARCHAR(100),
    H_ID INT,
    FOREIGN KEY (H_ID) REFERENCES Hospital(H_ID)
);

-- DOCTOR TABLE

CREATE TABLE Doctor (
    Doc_ID INT PRIMARY KEY AUTO_INCREMENT,
    D_Name VARCHAR(100),
    Specialty VARCHAR(100),
    Qualification VARCHAR(100),
    Phone VARCHAR(20),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);
-- MEDICAL RECORD TABLE

CREATE TABLE Medical_Record (
    Record_ID INT PRIMARY KEY AUTO_INCREMENT,
    Problem TEXT,
    Date_of_examination DATE,
    Notes TEXT,
    P_ID INT,
    FOREIGN KEY (P_ID) REFERENCES Patient(P_ID)
);
-- APPOINTMENT TABLE

CREATE TABLE Appointment (
    Appt_ID INT PRIMARY KEY AUTO_INCREMENT,
    Appt_Date DATE,
    Appt_Time TIME,
    Status VARCHAR(50),
    P_ID INT,
    Doc_ID INT,
    FOREIGN KEY (P_ID) REFERENCES Patient(P_ID),
    FOREIGN KEY (Doc_ID) REFERENCES Doctor(Doc_ID)
);
-- RELATION: PATIENT ADMITTED IN HOSPITAL (1:N)
CREATE TABLE Admitted_In (
    P_ID INT,
    H_ID INT,
    PRIMARY KEY (P_ID, H_ID),
    FOREIGN KEY (P_ID) REFERENCES Patient(P_ID),
    FOREIGN KEY (H_ID) REFERENCES Hospital(H_ID)
);
-- RELATION: PATIENT TREATED BY DOCTOR (M:N)

CREATE TABLE Treated_By (
    P_ID INT,
    Doc_ID INT,
    PRIMARY KEY (P_ID, Doc_ID),
    FOREIGN KEY (P_ID) REFERENCES Patient(P_ID),
    FOREIGN KEY (Doc_ID) REFERENCES Doctor(Doc_ID)
);
-- RELATION: MEDICAL RECORD CREATED BY DOCTOR (N:1)

CREATE TABLE Created_By (
    Record_ID INT,
    Doc_ID INT,
    PRIMARY KEY (Record_ID, Doc_ID),
    FOREIGN KEY (Record_ID) REFERENCES Medical_Record(Record_ID),
    FOREIGN KEY (Doc_ID) REFERENCES Doctor(Doc_ID)
);
-- RELATION: PATIENT BOOKS APPOINTMENT WITH DOCTOR (M:N)

CREATE TABLE Booked_For (
    P_ID INT,
    Doc_ID INT,
    Appt_ID INT,
    PRIMARY KEY (P_ID, Doc_ID, Appt_ID),
    FOREIGN KEY (P_ID) REFERENCES Patient(P_ID),
    FOREIGN KEY (Doc_ID) REFERENCES Doctor(Doc_ID),
    FOREIGN KEY (Appt_ID) REFERENCES Appointment(Appt_ID)
);

INSERT INTO Hospital VALUES
(1, 'Cairo Hospital', 'Nasr City', 'Cairo', '0100000000', 200),
(2, 'Tanta Hospital', 'El Bahr St', 'Tanta', '0111111111', 150);

INSERT INTO Department VALUES
(1, 'Cardiology', 'Floor 1', 1),
(2, 'Dentistry', 'Floor 2', 1),
(3, 'Neurology', 'Floor 1', 2);

INSERT INTO Doctor VALUES
(1, 'Dr Ahmed', 'Cardiology', 'PhD', '0122222222', 1),
(2, 'Dr Sara', 'Dentistry', 'Master', '0133333333', 2),
(3, 'Dr Ali', 'Neurology', 'PhD', '0144444444', 3);

INSERT INTO Patient VALUES
(1, 'Omar', 'Male', '2000-01-01', '0155555555', 'INS123', 'Tanta'),
(2, 'Mona', 'Female', '1999-05-10', '0166666666', 'INS456', 'Cairo'),
(3, 'Youssef', 'Male', '2001-03-15', '0177777777', 'INS789', 'Giza');

INSERT INTO Medical_Record VALUES
(1, 'Heart problem', '2026-05-01', 'Stable', 1),
(2, 'Tooth pain', '2026-05-02', 'Needs filling', 2),
(3, 'Headache', '2026-05-03', 'Check MRI', 3);

INSERT INTO Appointment VALUES
(1, '2026-05-01', '10:00:00', 'Done', 1, 1),
(2, '2026-05-02', '11:00:00', 'Pending', 2, 2),
(3, '2026-05-03', '12:00:00', 'Done', 3, 3);

INSERT INTO Booked_For VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3);

INSERT INTO Treated_By VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO Created_By VALUES
(1, 1),
(2, 2),
(3, 3);
INSERT INTO Admitted_In VALUES
(1, 1),
(2, 1),
(3, 2);

SELECT * FROM Patient;
SELECT * FROM hospital;
SELECT * FROM department;
SELECT * FROM medical_record;
SELECT * FROM appointment;

-- FULLJOIN
SELECT P.p_Name, D.D_Name
FROM Patient P
LEFT JOIN Treated_By T ON P.P_ID = T.P_ID
LEFT JOIN Doctor D ON T.Doc_ID = D.Doc_ID
UNION
SELECT P.p_Name, D.D_Name
FROM Patient P
RIGHT JOIN Treated_By T ON P.P_ID = T.P_ID
RIGHT JOIN Doctor D ON T.Doc_ID = D.Doc_ID;


SELECT P.p_Name, D.D_Name
FROM Patient P
LEFT JOIN Treated_By T ON P.P_ID = T.P_ID
LEFT JOIN Doctor D ON T.Doc_ID = D.Doc_ID;

SELECT D.D_Name, P.p_Name
FROM Patient P
RIGHT JOIN Treated_By T ON P.P_ID = T.P_ID
RIGHT JOIN Doctor D ON T.Doc_ID = D.Doc_ID;

SELECT P.p_Name, D.D_Name, A.Appt_Date, A.Appt_Time, A.Status
FROM Appointment A
JOIN Patient P ON A.P_ID = P.P_ID
JOIN Doctor D ON A.Doc_ID = D.Doc_ID;

SELECT H.H_Name, COUNT(A.P_ID) AS Num_Patients
FROM Hospital H
JOIN Admitted_In A ON H.H_ID = A.H_ID
GROUP BY H.H_Name;

SELECT AVG(Capacity) AS Avg_Capacity
FROM Hospital;

SELECT MAX(Capacity) AS Max_Capacity,
       MIN(Capacity) AS Min_Capacity
FROM Hospital;