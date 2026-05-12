	
-- tạo bảng Bệnh nhân    
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15), 
    Age INT,
    Address VARCHAR(255)
);

-- bảng khoa
CREATE TABLE Departments (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_Name VARCHAR(100)
);


-- HÓA ĐƠN
CREATE TABLE invoices (
	invoice_id INT PRIMARY KEY,
    patient_id INT,
    dept_id INT,
    amount DECIMAL (10,2),
    
    CONSTRAINT FK_dept_id FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    CONSTRAINT FK_patient_id FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

-- Department_Revenue_View 

CREATE OR REPLACE VIEW Department_Revenue_View  AS
SELECT d.dept_id, COUNT(i.patient_id) total_patient, SUM(amount) total_revenue
FROM departments d
JOIN invoices i
WHERE d.dept_id = i.dept_id
GROUP BY d.dept_id;

DROP VIEW Department_Revenue_View;

SELECT * FROM Department_Revenue_View;

-- UPDATE VIEW
UPDATE Department_Revenue_View
SET total_revenue = 5000.00 
WHERE dept_id = 1;

