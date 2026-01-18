--Bài Tổng hợp
create table OldCustomer (
	id serial primary key,
	name varchar(100),
	city varchar(50)
);

create table NewCustomer (
	id serial primary key,
	name varchar(100),
	city varchar(50)
)

-- Insert dữ liệu
INSERT INTO OldCustomer (name, city) VALUES
('John Doe', 'New York'),
('Alice Smith', 'Los Angeles'),
('Bob Johnson', 'Chicago'),
('Charlie Brown', 'New York'),
('David Lee', 'Los Angeles'),
('Eve Martinez', 'San Francisco'),
('Frank Wilson', 'New York'),
('Grace Taylor', 'Chicago'),
('Henry Davis', 'New York'),
('Ivy Thompson', 'Los Angeles');

INSERT INTO NewCustomer (name, city) VALUES
('Alice Smith', 'Los Angeles'),
('Bob Johnson', 'Chicago'),
('Jack Roberts', 'New York'),
('Kathy Green', 'San Francisco'),
('Leo Harris', 'New York'),
('Mia Clark', 'Chicago'),
('Noah Walker', 'Los Angeles'),
('Olivia Lewis', 'New York'),
('Paul Young', 'San Francisco'),
('Quinn Adams', 'New York');
--Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
select name, city
from OldCustomer
union
select name, city
from NewCustomer;
--Tìm khách hàng vừa thuộc bảng OldCustomers vừa thuộc bảng NewCustomers (INTERSECT)
select name, city
from OldCustomer
intersect
select name, city
from NewCustomer;
--Tính số lượng khách hàng ở từng thành phố (dùng GROUP BY city)
select city, count(*) as "Số lượng khách hàng"
from (
    select name, city
    from OldCustomer
    union
    select name, city
    from NewCustomer
) as "Tổng số khách hàng"
group by city;
--Tìm thành phố có nhiều khách hàng nhất (dùng Subquery và MAX)
select city
from (
    select city, count(*) as customer_count
    from (
        select name, city
        from OldCustomer
        union
        select name, city
        from NewCustomer
    ) as all_customers
    group by city
) as city_counts
where customer_count = (
    select max(customer_count)
    from (
        select city, count(*) as customer_count
        from (
            select name, city
            from OldCustomer
            union
            select name, city
            from NewCustomer
        ) as all_customers
        group by city
    ) as max_counts
);