SELECT customers.region AS region_zakaznika, SUM(orders.sales) AS celkova_hodnota
FROM customers
JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY region