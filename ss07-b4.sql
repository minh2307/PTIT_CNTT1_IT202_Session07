select * from customers;
select * from orders;

select name, (
select count(customers_id) from orders o 
where o.customers_id = c.id 
) as 'total_orders' 
from customers c;