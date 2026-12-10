```sql
-- Insert Order Test Data

INSERT INTO orders
(customer_id, status, total_amount)
VALUES
(1, 'Pending', 1500.00),
(2, 'Processing', 900.00),
(3, 'Shipped', 120.50),
(4, 'Delivered', 250.00),
(5, 'Cancelled', 75.00);
```