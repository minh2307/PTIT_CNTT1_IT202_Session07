select * from customers;
select * from orders;

SELECT *
FROM customers
WHERE id IN (
    SELECT customers_id
    FROM orders
    GROUP BY customers_id
    HAVING SUM(total_amount) = (
        SELECT MAX(total_per_customer)
        FROM (
            SELECT SUM(total_amount) AS total_per_customer
            FROM orders
            GROUP BY customers_id
        ) t
    )
);


