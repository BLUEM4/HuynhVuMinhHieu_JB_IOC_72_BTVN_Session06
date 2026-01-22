-- [ Luyện tập ] Quản lý khóa học trực tuyến
CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT 
);

-- 1: Thêm ít nhất 6 khóa học
INSERT INTO Course (title, instructor, price, duration)
VALUES 
    ('Nhập môn SQL cơ bản', 'Nguyễn Văn A', 600000, 15),       
    ('Lập trình Python Demo', 'Trần Thị B', 0, 5),             
    ('Advanced Java Spring', 'Lê Văn C', 2500000, 40),        
    ('Web Fullstack Development', 'Phạm D', 1500000, 50),      
    ('Data Science with SQL', 'Dr. Data', 1200000, 25),       
    ('ReactJS Frontend Demo', 'Dev H', 200000, 10),            
    ('C# .NET Core API', 'Coder X', 900000, 35);               

-- 2: Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE Course
SET price = price * 1.15
WHERE duration > 30;

-- 3: Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM Course
WHERE title LIKE '%Demo%';

-- 4: Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT * FROM Course
WHERE title ILIKE '%SQL%';

-- 5: Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp giá giảm dần
SELECT * FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;