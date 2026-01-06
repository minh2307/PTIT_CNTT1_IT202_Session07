create table products(
	id int primary key,
    name varchar(100),
    price float(10,2)
);

drop table order_items;

create table order_items(
	order_id int,
	product_id int not null,
	quantity int,
    foreign key (product_id) references products(id),
	foreign key (order_id) references orders(id)
);


INSERT INTO products (id, name, price) VALUES
(1, 'Laptop Dell Inspiron', 15000000.00),
(2, 'Chuột Logitech', 350000.00),
(3, 'Bàn phím cơ Keychron', 2200000.00),
(4, 'Màn hình LG 24 inch', 4200000.00),
(5, 'Tai nghe Sony', 1800000.00),
(6, 'Ổ cứng SSD Samsung 1TB', 3200000.00),
(7, 'USB Sandisk 64GB', 250000.00);

truncate table order_items;

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 1),
(101, 2, 2),
(102, 2, 1),
(102, 7, 3),
(103, 4, 1),
(104, 5, 2),
(105, 6, 1),
(106, 1, 1),
(106, 2, 1),
(107, 2, 1);

select * from products
where id in (select product_id from order_items);
