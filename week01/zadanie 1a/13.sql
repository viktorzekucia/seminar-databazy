SELECT customers.customer_name AS MENO, SUM(orders.sales) AS CELKOVY_PREDAJ, AVG(orders.discount) AS PRIEMER, COUNT(DISTINCT orders.order_id) AS POCET,
CASE 
    WHEN SUM(orders.sales) > 2500 THEN 'VIP'
    ELSE 'REGULAR' 
END AS TYP_ZAKAZNIKA
FROM customers
JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY customer_name, customers.customer_id
ORDER BY CELKOVY_PREDAJ DESC;