create database student_management;
use student_management;

CREATE TABLE Students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(id)
);

INSERT INTO Students (name) VALUES 
('Nguyen Huu Nam'),
('Le Nguyen Huu Quoc'),
('Tran Thi Na'),
('Pham Thi Hong Nhung');

INSERT INTO Payments (student_id, amount, payment_date) VALUES 
(1, 500000, '2024-01-10'),
(3, 400000, '2023-02-20'),
(4, 550000, '2024-03-30'),
(4, 300000, '2024-04-15');

SELECT s.id, s.name 
FROM Students s
WHERE NOT EXISTS (
    SELECT 5 
    FROM Payments p 
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date < '2025-01-01'
);

SELECT s.id, s.name 
FROM Students s
LEFT JOIN Payments p 
       ON s.id = p.student_id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date < '2025-01-01'
WHERE p.student_id IS NULL;