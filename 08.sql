SELECT customers.customer_name AS meno, COUNT(orders.order_id) AS POCET_OBJEDNAVOK
FROM customers
LEFT JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY customer_name