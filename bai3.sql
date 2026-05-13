-- 1. Tạo bảng Bệnh nhân    
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15), 
    Age INT,
    Address VARCHAR(255)
);

-- 2. Tạo bảng Khoa
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_Name VARCHAR(100)
);

-- 3. Tạo bảng HÓA ĐƠN
CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    dept_id INT,
    amount DECIMAL (10,2),
    
    CONSTRAINT FK_dept_id FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    CONSTRAINT FK_patient_id FOREIGN KEY (patient_id) REFERENCES Patients(Patient_ID)
);

-- ==========================================
-- CHÈN DỮ LIỆU MẪU (Đúng thứ tự để không lỗi)
-- ==========================================
-- Phải có bệnh nhân trước thì mới có thể lập hóa đơn
INSERT INTO Patients (Full_Name, Phone, Age) VALUES 
('Nguyen Van A', '0901', 30),
('Le Thi B', '0902', 25),
('Tran Van C', '0903', 40);

INSERT INTO Departments VALUES (1, 'Khoa Nội'), (2, 'Khoa Ngoại');

-- Bây giờ mới lập hóa đơn cho bệnh nhân 1, 2, 3
INSERT INTO invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

-- ==========================================
-- TẠO VIEW THỐNG KÊ DOANH THU
-- ==========================================
CREATE OR REPLACE VIEW Department_Revenue_View AS
SELECT 
    d.dept_id, 
    d.dept_Name, -- Thêm tên khoa vào cho dễ nhìn báo cáo
    COUNT(i.patient_id) AS total_patient, 
    SUM(i.amount) AS total_revenue
FROM departments d
JOIN invoices i ON d.dept_id = i.dept_id -- Fix: Chuyển WHERE thành ON
GROUP BY d.dept_id, d.dept_Name;

-- Xem kết quả View
SELECT * FROM Department_Revenue_View;


-- KIỂM THỬ TÍNH TOÀN VẸN CỦA VIEW (UPDATE LỖI)

/*
PHÂN TÍCH LỖI:
Lệnh UPDATE dưới đây khi chạy sẽ báo lỗi 1288 (The target table is not updatable).
Nguyên nhân: View Department_Revenue_View là một Complex View (View phức hợp) vì nó sử dụng hàm tổng hợp (SUM, COUNT) và mệnh đề GROUP BY. Dữ liệu của nó không ánh xạ 1-1 với bảng gốc, nên MySQL cấm tuyệt đối việc UPDATE/INSERT trực tiếp thông qua View này.
*/

-- UPDATE Department_Revenue_View SET total_revenue = 5000.00 WHERE dept_id = 1;