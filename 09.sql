SELECT products.category AS KATEGORIA_PRODUKTU, AVG(orders.discount) AS PRIEMER
FROM products
LEFT JOIN orders ON orders.product_id = products.product_id
GROUP BY category