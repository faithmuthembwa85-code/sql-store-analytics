# Retail Store Sales & Operations Analytics (MySQL 8.0)

## About This Project
I built this project while working through the MySQL Full Course to practice designing normalized tables, enforcing constraints, seeding data, and answering business questions in MySQL Workbench. Every file here was written and tested locally.

## Database Design
The database uses three normalized tables:
- **employees**: staff who handle sales (`employee_id`, name, role, hourly pay, hire date)
- **products**: catalog items and stock levels (`product_id`, name, category, unit price, stock quantity)
- **transactions**: sales records linking an employee to a product with quantity and timestamp

```mermaid
erDiagram
    EMPLOYEES {
        int employee_id PK
        varchar first_name
        varchar last_name
        varchar role
        decimal hourly_pay
        date hire_date
    }
    PRODUCTS {
        int product_id PK
        varchar product_name
        varchar category
        decimal unit_price
        int stock_qty
    }
    TRANSACTIONS {
        int transaction_id PK
        int product_id FK
        int employee_id FK
        int quantity
        datetime transaction_date
    }

    EMPLOYEES ||--o{ TRANSACTIONS : records
    PRODUCTS ||--o{ TRANSACTIONS : includes
```

## Files
- `01_schema.sql` — Creates `retail_analytics` and the `employees`, `products`, and `transactions` tables with primary keys, foreign keys, and `CHECK` constraints.
- `02_seed_data.sql` — Inserts sample data (with customized employee names).
- `03_business_queries.sql` — Runs row-count checks, `JOIN` + `GROUP BY` revenue summaries, a `LEFT JOIN` employee sales summary, and a `v_low_stock_alerts` view.

## Sample Output
![Results Summary](images/results_summary.png)

## Concepts Practiced
- `CREATE DATABASE`, `USE`, `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `CHECK`
- `INSERT INTO` and `COUNT(*)` checks
- `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `ORDER BY`, `CASE`, and `CREATE VIEW`

## Currently Learning
- practicing with Larger datasets, subqueries, and window functions.

## How to Run
1. Open MySQL Workbench (MySQL 8.0+).
2. Run `01_schema.sql`, then `02_seed_data.sql`, then `03_business_queries.sql`.