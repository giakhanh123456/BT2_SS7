-- =========================================
-- TẠO DATABASE
-- =========================================
CREATE DATABASE IF NOT EXISTS TrainingDB;
USE TrainingDB;

-- =========================================
-- TẠO BẢNG HỌC VIÊN
-- =========================================
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

-- =========================================
-- TẠO BẢNG THANH TOÁN
-- =========================================
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(12,2),
    FOREIGN KEY (student_id)
        REFERENCES Students(student_id)
);

-- =========================================
-- THÊM DỮ LIỆU
-- =========================================
INSERT INTO Students
VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');

INSERT INTO Payments
VALUES
(101, 1, 5000000),
(102, 1, 7000000),
(103, 2, 3000000),
(104, 2, 2000000),
(105, 3, 12000000);

-- =========================================
-- CÂU LỆNH CŨ BỊ LỖI
-- =========================================
-- Lỗi:
-- Every derived table must have its own alias

/*
SELECT SUM(total_spent)
FROM (
    SELECT student_id,
           SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);
*/

-- =========================================
-- GIẢI THÍCH
-- =========================================
-- Derived Table = bảng tạm được tạo ra
-- từ một truy vấn con trong FROM.
--
-- SQL bắt buộc phải đặt Alias
-- để có tên tham chiếu cho bảng tạm đó.

-- =========================================
-- CÂU LỆNH ĐÚNG
-- =========================================
SELECT SUM(vip_students.total_spent) AS total_vip_revenue
FROM (
    SELECT student_id,
           SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;

-- =========================================
-- KẾT QUẢ MONG ĐỢI
-- =========================================
-- student 1 = 12,000,000
-- student 3 = 12,000,000
--
-- Tổng:
-- 24,000,000