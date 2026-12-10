```sql
-- Negative Database Tests
-- Project: E-commerce Database Testing

-- TC-DB-005: Verify duplicate email restriction
-- Expected: INSERT should fail because email must be unique.
INSERT INTO customers (first_name, last_name, email, city)
VALUES ('Test', 'User', 'ali@gmail.com', 'Baku');

-- TC-DB-006: Verify NOT NULL constraint
-- Expected: INSERT should fail because first_name cannot be NULL.
INSERT INTO customers (first_name, last_name, email, city)
VALUES (NULL, 'Test', 'nulltest@gmail.com', 'Baku');

-- TC-DB-007: Check invalid email format
-- Expected with current schema: INSERT will succeed.
-- Finding: No email format validation constraint exists.
INSERT INTO customers (first_name, last_name, email, city)
VALUES ('Test', 'User', 'invalid-email', 'Baku');
```