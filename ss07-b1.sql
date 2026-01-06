create database ss07;
use ss07;

create table customers (
	id int primary key,
	name varchar(100),
    email varchar(100)
);

create table orders(
	id int primary key,
    customers_id int not null,
    order_date date,
	total_amount DECIMAL(10,2),
    foreign key (customers_id) REFERENCES customers(id)
);


INSERT INTO customers (id, name, email) VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@gmail.com'),
(2, 'Trần Thị Bình', 'binh.tran@gmail.com'),
(3, 'Lê Văn Cường', 'cuong.le@gmail.com'),
(4, 'Phạm Thị Dung', 'dung.pham@gmail.com'),
(5, 'Hoàng Văn Em', 'em.hoang@gmail.com'),
(6, 'Vũ Thị Hoa', 'hoa.vu@gmail.com'),
(7, 'Đỗ Văn Khánh', 'khanh.do@gmail.com');

TRUNCATE TABLE orders;
INSERT INTO orders (id, customers_id, order_date, total_amount) VALUES
(101, 1, '2025-01-01', 150000.00),
(102, 2, '2025-01-03', 250000.50),
(103, 3, '2025-01-05', 320000.00),
(104, 1, '2025-01-06', 180000.75),
(105, 4, '2025-01-07', 99000.00),
(106, 5, '2025-01-08', 450000.00),
(107, 5, '2025-01-09', 210000.25);

select * from customers;

select * from orders;

select * from customers 
where id in (select customers_id from orders);	