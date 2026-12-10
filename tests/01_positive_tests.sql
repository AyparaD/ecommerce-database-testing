```sql
-- Positive Database Tests
-- Project: E-commerce Database Testing

-- TC-DB-001: Verify customer records
SELECT *
FROM customers;

-- TC-DB-002: Verify total customer count
SELECT COUNT(*) AS total_customers
FROM customers;

-- TC-DB-003: Verify customers from Baku
SELECT *
FROM customers
WHERE city = 'Baku';

-- TC-DB-004: Verify unique customer emails
SELECT COUNT(DISTINCT email) AS unique_emails
FROM customers;
```