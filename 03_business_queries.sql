USE retail_analytics;

-- 1. Quick check that all tables have rows
SELECT COUNT(*) AS employee_count FROM employees;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS transaction_count FROM transactions;

-- 2. Total revenue and units sold by product category
SELECT
    p.category,
    SUM(t.quantity) AS units_sold,
    ROUND(SUM(t.quantity * p.unit_price), 2) AS total_revenue
FROM transactions t
JOIN products p ON t.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 3. Sales totals by employee (LEFT JOIN keeps staff with 0 sales)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.role,
    COUNT(t.transaction_id) AS total_sales,
    ROUND(COALESCE(SUM(t.quantity * p.unit_price), 0), 2) AS revenue_generated
FROM employees e
LEFT JOIN transactions t ON e.employee_id = t.employee_id
LEFT JOIN products p ON t.product_id = p.product_id
GROUP BY e.employee_id, employee_name, e.role
ORDER BY revenue_generated DESC;

-- 4. Reusable view for low-stock inventory alerts
CREATE OR REPLACE VIEW v_low_stock_alerts AS
SELECT
    product_id,
    product_name,
    category,
    stock_qty,
    CASE
        WHEN stock_qty <= 3 THEN 'CRITICAL - Reorder immediately'
        WHEN stock_qty <= 15 THEN 'LOW - Monitor'
        ELSE 'OK'
    END AS stock_status
FROM products
WHERE stock_qty <= 15;

SELECT * FROM v_low_stock_alerts;