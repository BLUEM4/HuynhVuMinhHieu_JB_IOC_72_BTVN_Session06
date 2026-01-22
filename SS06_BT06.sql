-- [ Luyện tập ] Thống kê doanh thu cửa hàng

CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

-- Thêm dữ liệu mẫu 
INSERT INTO Orders (customer_id, order_date, total_amount) 
VALUES 
    (1, '2023-01-15', 10000000), 
    (2, '2023-05-20', 20000000),  
    (3, '2024-02-10', 45000000),  
    (1, '2024-03-15', 15000000),  
    (4, '2024-06-01', 5000000),
    (2, '2024-08-20', 60000000),  
    (5, '2024-11-11', 2500000);

-- 1: Thống kê tổng quan
SELECT 
    SUM(total_amount) AS total_revenue,       
    COUNT(id) AS total_orders,                
    AVG(total_amount) AS average_order_value  
FROM Orders;

-- 2: Doanh thu theo năm
SELECT 
    EXTRACT(YEAR FROM order_date) AS year, 
    SUM(total_amount) AS yearly_revenue    
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date);

-- 3: Lọc các năm có doanh thu cao
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000; 

-- 4: Top 5 đơn hàng giá trị cao nhất
SELECT * FROM Orders
ORDER BY total_amount DESC
LIMIT 5;