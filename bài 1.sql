CREATE DATABASE Hospital_Management;
USE Hospital_Management;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100) NOT NULL,
    Age INT,
    Room_Number VARCHAR(20),
    HIV_Status VARCHAR(50),
    Mental_Health_History TEXT
);

INSERT INTO Patients
(Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
('Nguyen Van A', 25, 'A101', 'Negative', 'None'),
('Tran Thi B', 30, 'B202', 'Positive', 'Depression'),
('Le Van C', 40, 'C303', 'Negative', 'Anxiety');

-- tạo view cho lễ tân
CREATE VIEW Reception_Patient_View AS
SELECT
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

-- xem dữ liệu qua view
SELECT * FROM Reception_Patient_View;

-- update hợp lệ
UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;

-- update sai sẽ bị chặn
UPDATE Reception_Patient_View
SET Age = -5
WHERE Patient_ID = 2;

-- xem dữ liệu gốc
SELECT * FROM Patients;
