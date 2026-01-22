-- [ Luyện tập ] Quản lý khách hàng và điểm thưởng

CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    points INT
);

-- 1. Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO Customer (name, email, phone, points) VALUES
('Nguyễn Văn A', 'vana@example.com', '0123456789', 150),
('Trần Thị B', 'thib@example.com', '0987654321', 200),
('Lê Văn C', 'vanc@example.com', '0112233445', 300),
('Phạm Thị D', 'thid@example.com', '0556677889', 100),
('Hoàng Văn E', 'vane@example.com', '0334455667', 250),
('Vũ Thị F', 'thif@example.com', '0778899001', 400),
('Nguyễn Thị G', NULL, '0223344556', 180); 

-- 2. Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name FROM Customer;
-- 3. Tìm các khách hàng chưa có email (IS NULL)
SELECT * FROM Customer WHERE email IS NULL;
-- 4. Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
SELECT * 
FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;
-- 5. Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT * 
FROM Customer
ORDER BY name DESC;