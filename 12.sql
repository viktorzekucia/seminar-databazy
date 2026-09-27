SELECT customers.region AS REGION,
SUM(CASE 
    WHEN orders.sales > 1000 THEN 1  
    ELSE 0  
END) AS high_value,
SUM(CASE 
    WHEN orders.sales <= 1000 THEN 1  
    ELSE 0 
END) AS low_value
FROM customers
JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY region;