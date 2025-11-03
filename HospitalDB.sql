CREATE DATABASE HospitalDB
GO

USE HospitalDB
GO

-- Create Tables 
CREATE TABLE Patients
(
    PatientID  INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(250) NOT NULL,
    DOB DATETIME NOT NULL,
    Gender NVARCHAR(20),
    Phone NVARCHAR(15),
    Address NVARCHAR(250)
);

CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Specialty NVARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    Date DATETIME NOT NULL,
    Status NVARCHAR(50),
    Notes NVARCHAR(250),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

CREATE TABLE Medications (
    MedicationID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(250),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Prescriptions (
    PrescriptionID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL,
    MedicationID INT NOT NULL,
    Quantity INT,
    Dosage NVARCHAR(250),
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID),
    FOREIGN KEY (MedicationID) REFERENCES Medications(MedicationID)
);

-- Seeding Data
INSERT INTO Patients (FullName, DOB, Gender, Phone, Address)
VALUES
('Nguyễn Văn A', '1990-05-12', 'Male', '0912345678', 'Hà Nội'),
('Trần Thị B', '1985-08-22', 'Female', '0987654321', 'Hồ Chí Minh'),
('Lê Văn C', '2000-01-10', 'Male', '0971234567', 'Đà Nẵng'),
('Phạm Thị D', '1995-06-18', 'Female', '0962345678', 'Cần Thơ'),
('Hoàng Minh E', '1988-12-30', 'Male', '0953456789', 'Hải Phòng');

INSERT INTO Doctors (FullName, Specialty, Phone, Email)
VALUES
('Đặng Văn P', 'Nội tổng quát', '0911111111', 'dangp@hospital.com'),
('NguyễnHữuQ','Ngoạikhoa','0922222222', 'nguyenq@hospital.com'),
('Trần Thị R', 'Nhi khoa', '0933333333', 'tranr@hospital.com'),
('Lê Hoàng S', 'Tim mạch', '0944444444', 'lehs@hospital.com'),
('Phạm Minh T', 'Thần kinh', '0955555555', 'phamt@hospital.com');

INSERT INTO Appointments (PatientID, DoctorID, Date, Status, Notes)
VALUES
(1, 1, '2025-03-18 10:00:00', 'Chờ khám', 'Khám tổng quát định kỳ'),
(2, 3, '2025-03-19 09:30:00', 'Đã khám', 'Sốt cao, kiểm tra tình trạng nhiễm virus'),
(3, 2, '2025-03-20 14:00:00', 'Chờ khám', 'Đau bụng dữ dội, nghi ngờ viêm ruột thừa'),
(4, 5, '2025-03-21 16:00:00', 'Đã khám', 'Đau đầu kéo dài, cần kiểm tra thần kinh'),
(5, 4, '2025-03-22 11:00:00', 'Chờ khám', 'Tư vấn sức khỏe tim mạch');

INSERT INTO Medications (Name, Description, Price, Stock)
VALUES
('Paracetamol', 'Thuốc giảm đau, hạ sốt', 5000, 100),
('Amoxicillin', 'Kháng sinh điều trị nhiễm khuẩn', 15000, 50),
('Ibuprofen', 'Thuốc giảm đau, kháng viêm', 12000, 80),
('Cimetidine', 'Thuốc điều trị đau dạ dày', 20000, 30),
('Diazepam', 'Thuốc an thần, giảm lo âu', 25000, 20);

INSERT INTO Prescriptions (AppointmentID, MedicationID, Quantity, Dosage)
VALUES
(1, 1, 2, 'Uống 1 viên mỗi 8 giờ'),
(2, 2, 1, 'Uống 1 viên mỗi ngày trong 5 ngày'),
(3, 4, 3, 'Uống 1 viên trước khi ăn sáng'),
(4, 5, 1, 'Uống 1 viên mỗi tối trước khi ngủ'),
(5, 3, 2, 'Uống 1 viên mỗi 6 giờ nếu đau');

-- 1. Queries
SELECT * FROM dbo.Patients

SELECT * FROM dbo.Doctors
WHERE Specialty = N'Nội Tổng Quát'

SELECT a.AppointmentID,  p.FullName AS 'PatientName', d.FullName AS 'DoctorName', a.[Date], a.[Status] 
FROM dbo.Appointments a
LEFT JOIN dbo.Patients p ON a.PatientID = p.PatientID
LEFT JOIN dbo.Doctors d ON a.DoctorID = d.DoctorID

SELECT * FROM Medications
WHERE Stock < 10

SELECT 
    pr.PrescriptionID,
    pa.FullName AS 'PatientName',
    m.Name AS 'MedicationName',
    pr.Quantity,
    pr.Dosage
FROM dbo.Prescriptions pr
JOIN dbo.Appointments a ON pr.AppointmentID = a.AppointmentID
JOIN dbo.Patients pa ON a.PatientID = pa.PatientID
JOIN dbo.Medications m ON pr.MedicationID = m.MedicationID;

SELECT a.DoctorID, d.FullName, COUNT(a.DoctorID) AS 'Lịch Khám'
FROM dbo.Appointments a
JOIN dbo.Doctors d ON a.DoctorID = d.DoctorID
GROUP BY a.DoctorID, d.FullName

UPDATE dbo.Appointments
SET [Status] = N'Đã Khám'
WHERE [Status] = N'Chờ Khám'

--2.Views
CREATE VIEW vw_PatientAppointments
AS
SELECT 
    a.AppointmentID,
    p.FullName AS PatientName,
    d.FullName AS DoctorName,
    a.[Date],
    a.[Status]
FROM dbo.Appointments a
JOIN dbo.Patients p ON a.PatientID = p.PatientID
JOIN dbo.Doctors d ON a.DoctorID = d.DoctorID;
GO

CREATE VIEW vw_TopDoctors
AS
SELECT TOP 3
    d.FullName AS DoctorName,
    d.Specialty,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM dbo.Doctors d
JOIN dbo.Appointments a ON d.DoctorID = a.DoctorID
GROUP BY d.FullName, d.Specialty
ORDER BY COUNT(a.AppointmentID) DESC;
GO

-- 3. Stored Procedure
CREATE PROCEDURE sp_GetPatientHistory
@PatientID INT
AS
BEGIN
SELECT 
        a.AppointmentID,
        p.FullName AS PatientName,
        d.FullName AS DoctorName,
        a.[Date],
        a.[Status],
        a.Notes
    FROM dbo.Appointments a
    JOIN dbo.Patients p ON a.PatientID = p.PatientID
    JOIN dbo.Doctors d ON a.DoctorID = d.DoctorID
    WHERE a.PatientID = @PatientID
    ORDER BY a.[Date] DESC;
END
GO

CREATE PROCEDURE sp_UpdateAppointmentStatus
    @AppointmentID INT,
    @NewStatus NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Appointments
    SET [Status] = @NewStatus
    WHERE AppointmentID = @AppointmentID
END
GO

CREATE PROCEDURE sp_AddPrescription
    @AppointmentID INT,
    @MedicationID INT,
    @Quantity INT,
    @Dosage NVARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.Prescriptions (AppointmentID, MedicationID, Quantity, Dosage)
    VALUES (@AppointmentID, @MedicationID, @Quantity, @Dosage)
END
GO