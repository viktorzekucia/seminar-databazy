SELECT customers.region AS REGION, SUM(orders.sales) AS HODNOTA_PREDAJA, AVG(orders.discount) AS PRIEMER_HODNOTA_ZLAVY, COUNT(orders.order_id) AS POCET_OBJEDNAVOK
FROM customers
JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY region