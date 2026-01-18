-- [Bài tập] Quản lý nhân viên và phòng ban
CREATE TABLE Department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department_id INT,
    salary NUMERIC(10, 2)
);

insert into department (name) values 
('it'),             -- id 1 (lương cao)
('kinh doanh'),     -- id 2 (lương khá)
('hành chính'),     -- id 3 (lương thấp)
('marketing');      -- id 4 (không có nhân viên)

insert into employee (full_name, department_id, salary) values 
-- phòng it (id 1): lương rất cao để test > 10 triệu
('nguyen van a', 1, 25000000),
('tran van b', 1, 15000000),

-- phòng kinh doanh (id 2): lương trung bình vừa đủ > 10 triệu
('le thi c', 2, 12000000),
('pham van d', 2, 9000000),  -- trung bình sẽ là 10.5 triệu

-- phòng hành chính (id 3): lương thấp để test việc bị loại bỏ
('hoang van e', 3, 8000000),
('vu thi f', 3, 6000000);    -- trung bình là 7 triệu

-- lưu ý: không ai có department_id = 4 (marketing) cả


-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
select e.full_name, d.name as department_name
from Employee e
inner join department d on e.department_id = d.id;select e.full_name, d.name as department_name
from Employee e
inner join department d on e.department_id = d.id;
-- Tính lương trung bình của từng phòng ban, hiển thị:
--	a.department_name
--	b.avg_salary
--	c.Gợi ý: dùng GROUP BY và bí danh cột
select d.name as department_name, avg(e.salary) as avg_salary
from Department d
join employee e on d.id = e.department_id
group by d.name;
--Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
select d.name as department_name, avg(e.salary) as avg_salary
from Department d
join employee e on d.id = e.department_id
group by d.name
having avg(e.salary) > 10000000;
--Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
select d.name as department_name
from department d
left join employee e on d.id = e.department_id
where e.id is null;