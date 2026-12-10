```sql
-- Database Validation Tests
-- Project: E-commerce Database Testing

-- TC-DB-008: Verify customer ID is unique
SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Expected: 0 rows.

-- TC-DB-009: Verify required fields are not NULL
SELECT *
FROM customers
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL;

-- Expected: 0 rows.

-- TC-DB-010: Verify duplicate emails do not exist
SELECT email, COUNT(*)
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- Expected: 0 rows.
```