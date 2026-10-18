WITH unique_invoices AS (
    SELECT DISTINCT
        customer_id,
        invoice_no,
        invoice_date
    FROM retail_sales
    WHERE customer_id IS NOT NULL
),
invoice_lead AS (
    SELECT 
        customer_id,
        invoice_no,
        invoice_date,
        LEAD(invoice_date) OVER(
            PARTITION BY customer_id 
            ORDER BY invoice_date
        ) AS next_invoice_date
    FROM unique_invoices
)
SELECT 
    customer_id,
    invoice_no,
    DATE(invoice_date) AS invoice_date,
    DATE(next_invoice_date) AS next_invoice_date,
    EXTRACT(DAY FROM (next_invoice_date - invoice_date)) AS days_to_next_invoice
FROM invoice_lead
WHERE next_invoice_date IS NOT NULL
ORDER BY days_to_next_invoice DESC;
