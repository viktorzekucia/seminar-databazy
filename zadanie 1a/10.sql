SELECT customers.customer_name AS MENO, SUM(orders.sales) AS CELKOVA_HODNOTA
FROM customers
JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY customer_name
HAVING SUM(orders.sales) > 2000;