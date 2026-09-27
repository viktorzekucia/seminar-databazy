SELECT orders.order_id AS identifikator_objednavky, customers.customer_name AS meno_zakaznika, orders.sales AS hodnota_predaja
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
WHERE orders.sales > 500 
ORDER BY orders.sales DESC;