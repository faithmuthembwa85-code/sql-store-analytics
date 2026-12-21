USE retail_analytics;

INSERT INTO employees (first_name, last_name, role, hourly_pay, hire_date) VALUES
("Maya", "Abraham", "Store Manager", 28.50, "2023-03-15"),
("Marcus", "Handerson", "Sales Associate", 18.00, "2024-06-04"),
("Hannah", "Jason", "Sales Associate", 19.25, "2024-07-10"),
("David", "Ogu", "Cashier", 16.50, "2025-02-25");

INSERT INTO products (product_name, category, unit_price, stock_qty) VALUES
("Wireless Mouse", "Electronics", 25.00, 40),
("Mechanical Keyboard", "Electronics", 85.00, 15),
("Insulated Water Bottle", "Lifestyle", 22.50, 60),
("Notebook Set (3-Pack)", "Stationery", 14.00, 3),
("USB-C Hub", "Electronics", 45.00, 18),
("Desk Lamp", "Home Office", 38.00, 2);

INSERT INTO transactions (product_id, employee_id, quantity, transaction_date) VALUES
(1, 2, 3, '2026-11-02 10:15:00'),
(2, 1, 2, '2026-11-03 14:30:00'),
(3, 3, 5, '2026-11-05 11:20:00'),
(4, 4, 4, '2026-11-06 16:45:00'),
(5, 2, 2, '2026-11-08 13:10:00'),
(6, 1, 1, '2026-11-10 09:50:00'),
(2, 3, 1, '2026-11-12 17:05:00'),
(1, 4, 2, '2026-11-15 12:40:00'),
(5, 1, 3, '2026-11-18 15:25:00'),
(3, 2, 4, '2026-11-20 10:00:00');