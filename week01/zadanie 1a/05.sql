SELECT products.product_name AS nazov_produktu, SUM(orders.sales) AS celkova_hodnota
FROM products
LEFT JOIN orders ON products.product_id = orders.product_id
GROUP BY product_name;