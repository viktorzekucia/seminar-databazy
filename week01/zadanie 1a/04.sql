SELECT customers.region AS region, SUM(orders.sales) AS celkova_hodnota
FROM customers
LEFT JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY region;
