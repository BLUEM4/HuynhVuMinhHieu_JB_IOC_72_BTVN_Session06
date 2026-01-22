-- [ Luyện tập ] Quản lý nhân viên công ty

CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10, 2),
    hire_date DATE
);
-- 1. Thêm 6 nhân viên mới
INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
('Nguyễn Văn An', 'IT', 8000000.00, '2023-02-15'),
('Trần Thị Bình', 'HR', 7000000.00, '2023-05-20'),
('Lê Văn Cường', 'IT', 9000000.00, '2022-11-10'),
('Phạm Thị Dung', 'Finance', 5000000.00, '2023-08-05'),
('Hoàng Văn Em', 'Marketing', 6000000.00, '2023-03-25'),
('Vũ Thị An', 'IT', 7500000.00, '2024-01-12');

-- 2. Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
UPDATE Employee
SET salary = salary * 1.10
WHERE department = 'IT';

-- 3. Xóa nhân viên có mức lương dưới 6,000,000
DELETE FROM Employee
WHERE salary < 6000000.00;

--4. Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
SELECT * FROM Employee
WHERE full_name ILIKE '%An%';

-- 5. Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
SELECT * FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';