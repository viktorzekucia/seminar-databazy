WITH monthly_customer_sales AS (
    SELECT 
        country,
        DATE_TRUNC('month', invoice_date)::date AS month,
        customer_id,
        SUM(quantity * unit_price) AS total_amount,
        DENSE_RANK() OVER (
            PARTITION BY country, DATE_TRUNC('month', invoice_date)::date
            ORDER BY SUM(quantity * unit_price) DESC
        ) AS sales_rank
    FROM retail_sales
    WHERE customer_id IS NOT NULL
    GROUP BY country, DATE_TRUNC('month', invoice_date)::date, customer_id
)
SELECT 
    country,
    month,
    customer_id,
    total_amount,
    sales_rank
FROM monthly_customer_sales
WHERE sales_rank BETWEEN 1 AND 5
ORDER BY country ASC, month ASC, sales_rank ASC, customer_id ASC;
