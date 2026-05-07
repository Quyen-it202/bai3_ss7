create database bai3_ss7_db;
use bai3_ss7_db;


CREATE TABLE Payments (
    id INT PRIMARY KEY,
    student_id INT,
    payment_date DATE,
    amount DECIMAL(10,2)
);

CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);


INSERT INTO Students (id, name, email) VALUES
(1, 'An', 'an@gmail.com'),
(2, 'Binh', 'binh@gmail.com'),
(3, 'Cuong', 'cuong@gmail.com'),
(4, 'Dung', 'dung@gmail.com'),
(5, 'Hanh', 'hanh@gmail.com'),
(6, 'Khanh', 'khanh@gmail.com'),
(7, 'Linh', 'linh@gmail.com'),
(8, 'Minh', 'minh@gmail.com'),
(9, 'Nam', 'nam@gmail.com'),
(10, 'Phuc', 'phuc@gmail.com');


INSERT INTO Payments (id, student_id, payment_date, amount) VALUES
(1, 1, '2024-03-10', 100.00),  -- có thanh toán 2024
(2, 2, '2023-05-12', 150.00),  -- chỉ 2023
(3, 3, '2024-07-21', 200.00),  -- có thanh toán 2024
(4, 4, '2022-11-01', 120.00),  -- cũ
(5, 5, '2024-01-15', 300.00),  -- có thanh toán 2024
(6, 6, '2023-09-09', 180.00),  -- chỉ 2023
(7, 7, '2024-12-30', 250.00),  -- có thanh toán 2024
(8, 8, '2021-06-18', 90.00),   -- rất cũ
(9, 2, '2024-08-08', 220.00),  -- student 2 có thêm 2024
(10, 9, '2023-03-03', 130.00);


-- Bạn A
SELECT * FROM Students
WHERE id NOT IN (SELECT student_id FROM Payments WHERE YEAR(payment_date) = '2024');
-- với cách làm này sql sẽ đưa cả 10 dòng vào tập sau đó mới so sánh. Còn NOT EXISTS sẽ đọc 1 dòng xong dừng nó chỉ cần biết có tồn tại kết quả đúng hay không, nếu không có scan phạm vi rất nhỏ rồi kết luận
-- NOT IN ở scale lớn: tốn RAM, CPU và có thể bị rỗng nếu id có NULL
-- NOT EXIST: Short-circuit -> giảm số dòng đọc

-- Bạn B
SELECT * FROM Students
WHERE NOT EXISTS (SELECT student_id 
				FROM Payments 
				WHERE  Payments.student_id = Students.id
					AND YEAR(payment_date) = '2024')
