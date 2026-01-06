SELECT c.id, c.name, c.email, (
        SELECT SUM(o.total_amount)
        FROM orders o
        WHERE o.customers_id = c.id
    ) AS total_money
FROM customers c
GROUP BY c.id, c.name, c.email
HAVING (
    SELECT SUM(o.total_amount)
    FROM orders o
    WHERE o.customers_id = c.id
) >= (
    SELECT AVG(total_amount)
    FROM orders
);

