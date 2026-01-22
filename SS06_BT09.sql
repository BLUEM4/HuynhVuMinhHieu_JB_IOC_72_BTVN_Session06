-- [ Luyện tập ] Phân tích sản phẩm và doanh số

CREATE TABLE Product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2)
);

CREATE TABLE OrderDetail (
    id SERIAL PRIMARY KEY,
    order_id INT, -- Liên kết với bảng Orders (nếu có)
    product_id INT,
    quantity INT
);

-- Thêm dữ liệu mẫu
INSERT INTO Product (name, category, price) VALUES
    ('Laptop Dell XPS', 'Electronics', 30000000),     
    ('MacBook Pro', 'Electronics', 40000000),         
    ('Chuột Logitech', 'Accessories', 500000),       
    ('Bàn phím cơ', 'Accessories', 1500000),          
    ('Màn hình Samsung', 'Electronics', 5000000),    
    ('Tai nghe Sony', 'Audio', 2000000);             

INSERT INTO OrderDetail (order_id, product_id, quantity) VALUES
    (1, 1, 1), 
    (1, 3, 2), 
    (2, 2, 1), 
    (3, 4, 5), 
    (4, 1, 1); 

-- 1: Tính tổng doanh thu từng sản phẩm
SELECT p.name AS product_name, SUM(p.price * od.quantity) AS total_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name;

-- 2: Tính doanh thu trung bình theo từng loại sản phẩm (Category)
SELECT p.category, AVG(p.price * od.quantity) AS avg_revenue_per_item
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category;

-- 3: Lọc loại sản phẩm có doanh thu trung bình > 20 triệu
SELECT p.category, AVG(p.price * od.quantity) AS avg_revenue_per_item
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price * od.quantity) > 20000000;

-- 4: Hiển thị sản phẩm có doanh thu > mức trung bình của toàn bộ sản phẩm

-- 5: Liệt kê toàn bộ sản phẩm và số lượng bán được (kể cả chưa bán)
SELECT p.name, COALESCE(SUM(od.quantity), 0) AS total_quantity_sold
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name;
