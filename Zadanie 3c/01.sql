SET datestyle = 'ISO, DMY';
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id INTEGER NULL,
    invoice_no VARCHAR(20),
    stock_code VARCHAR(50),
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    unit_price NUMERIC(10, 2),
    customer_id INTEGER,
    country VARCHAR(100)
);
SELECT * FROM orders LIMIT 10;
