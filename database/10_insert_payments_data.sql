-- Insert Test Data into Payments

INSERT INTO payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'Credit Card', 'Completed', 1500.00),
(2, 'Debit Card', 'Completed', 900.00),
(3, 'PayPal', 'Pending', 241.00),
(4, 'Bank Transfer', 'Completed', 250.00),
(5, 'Credit Card', 'Failed', 75.00);