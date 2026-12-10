# E-commerce Database Testing Project

## Project Overview

This project focuses on database testing of a simulated e-commerce system using PostgreSQL.

The purpose of the project is to validate database structure, data integrity, constraints, relationships, business rules, and SQL query results through positive, negative, boundary, and validation testing.

## Technologies Used

- PostgreSQL 18
- pgAdmin 4
- SQL
- Visual Studio Code
- Mermaid (Entity Relationship Diagram)

## Database Structure

The database is named `ecommerce_db` and contains five main tables:

| Table | Description |
|---|---|
| customers | Stores customer information |
| products | Stores product details and stock quantities |
| orders | Stores customer orders |
| order_items | Stores products included in orders |
| payments | Stores payment information |

## Entity Relationship Diagram

The database relationships are illustrated below:

![E-commerce ERD](diagrams/ecommerce-erd-1.png)

## Testing Scope

The project covers the following testing areas:

- **Positive Testing:** Valid data insertion and successful SQL operations.
- **Negative Testing:** Invalid data insertion and constraint validation.
- **Boundary Testing:** Minimum and maximum allowed values.
- **Data Integrity Testing:** Primary keys, foreign keys, unique constraints, and NULL validation.
- **JOIN Testing:** Validation of relationships between multiple tables.
- **Aggregate Testing:** COUNT, SUM, AVG, MIN, MAX, GROUP BY, and HAVING.
- **Subquery Testing:** Validation of nested SQL queries.
- **Business Logic Testing:** Order, order item, and payment amount consistency.

## Project Structure

```text
ecommerce-database-testing/
│
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_test_data.sql
│   ├── 03_create_products_table.sql
│   ├── 04_insert_products_data.sql
│   ├── 05_create_orders_table.sql
│   ├── 06_insert_orders_data.sql
│   ├── 07_create_order_items_table.sql
│   ├── 08_insert_order_items_data.sql
│   ├── 09_create_payments_table.sql
│   └── 10_insert_payments_data.sql
│
├── tests/
│   ├── 01_positive_tests.sql
│   ├── 02_negative_tests.sql
│   └── 03_validation_tests.sql
│
├── test-cases/
│   └── database-test-cases.md
│
├── test-results/
│   └── test-execution-results.md
│
├── diagrams/
│   ├── ecommerce-erd.md
│   └── ecommerce-erd.png
│
└── README.md
```

## Defect Tracking

The testing process identified the following issues:

| Defect ID | Description | Severity | Status |
|---|---|---|---|
| BUG-DB-001 | Invalid email format was accepted | Medium | Fixed |
| BUG-DB-002 | Order total mismatch | Medium | Open |

BUG-DB-001 was addressed by adding an email format CHECK constraint and successfully retested.

BUG-DB-002 identifies an inconsistency between the order total, order items total, and payment amount that requires further investigation.

## Test Documentation

Detailed test scenarios and execution results are documented in:

- `test-cases/database-test-cases.md`
- `test-results/test-execution-results.md`

## Project Objective

The objective is to demonstrate practical SQL and database testing skills, including relational database validation, data integrity testing, defect identification, and test documentation.