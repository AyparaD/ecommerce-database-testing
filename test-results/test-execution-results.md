# Test Execution Results — E-commerce Database

**Database:** PostgreSQL 18  
**Project:** E-commerce Database Testing

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-DB-001 | Insert valid customer records | 5 records inserted | 5 records inserted | PASS |
| TC-DB-002 | Insert duplicate email | Database rejects duplicate email | Duplicate email rejected by UNIQUE constraint | PASS |
| TC-DB-003 | Insert NULL first_name | Database rejects NULL value | Rejected by NOT NULL constraint | PASS |
| TC-DB-004 | Insert invalid email format | Database rejects invalid email | Initially accepted; defect identified and fixed | FAIL → FIXED |
| TC-DB-005 | Verify customer count | 6 customers | 6 customers initially verified | PASS |
| TC-DB-006 | Verify customers from Baku | 4 customers | 4 customers found | PASS |
| TC-DB-007 | Verify unique email count | All emails are unique | 6 unique emails initially verified | PASS |
| TC-DB-008 | Verify customer ID uniqueness | No duplicate IDs | No duplicate IDs found | PASS |
| TC-DB-009 | Verify required fields are not NULL | 0 rows | 0 rows returned | PASS |
| TC-DB-010 | Verify duplicate emails do not exist | 0 rows | 0 rows returned | PASS |
| TC-DB-011 | Retest invalid email format | Database rejects invalid email | Rejected by CHECK constraint | PASS |

## Defect Report

**Defect ID:** BUG-DB-001

**Title:** Database accepts invalid email formats.

**Severity:** Medium

**Description:** The customers table initially accepted invalid email values because no email format validation constraint existed.

**Resolution:** Added `customers_email_format_check` CHECK constraint.

**Retest Result:** PASS

## Notes

- Duplicate email validation is enforced by UNIQUE constraint.
- Required fields are protected by NOT NULL constraints.
- Email format validation is enforced by CHECK constraint.
- TC-DB-004 initially failed and was fixed.
- TC-DB-011 confirms the fix.
- Customer count was initially 6; additional test records were created during testing.

## Product Table Test Results

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-PROD-001 | Insert product with negative price | Database rejects record | Rejected by chk_product_price | PASS |
| TC-PROD-002 | Insert product with negative stock | Database rejects record | Rejected by chk_stock_quantity | PASS |
| TC-PROD-003 | Insert product with zero stock | Database accepts record | Record inserted successfully | PASS |
| TC-PROD-004 | Verify product records | 5 initial products | 5 initial products verified | PASS |
| TC-PROD-005 | Verify product price aggregates | Correct MIN, MAX, AVG values | 75.00, 1500.00, 569.10 | PASS |


## Orders Table Test Results

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-ORD-001 | Verify INNER JOIN between orders and customers | 5 matching records | 5 records returned | PASS |
| TC-ORD-002 | Insert order with invalid customer_id | Database rejects record | Foreign Key constraint error | PASS |
| TC-ORD-003 | Insert order with negative amount | Database rejects record | CHECK constraint error | PASS |
| TC-ORD-004 | Insert order with invalid status | Database rejects record | CHECK constraint error | PASS |
| TC-ORD-005 | Verify order status distribution | 5 statuses with 1 order each | 5 statuses returned | PASS |

### Orders Testing Summary

- Foreign Key relationship verified.
- Order amount validation verified.
- Order status validation verified.
- INNER JOIN query executed successfully.
- Invalid data insertion was rejected.

## Order Items Table Test Results

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-OI-001 | Verify order items insertion | 5 records inserted | 5 records returned | PASS |
| TC-OI-002 | Insert invalid order_id | Foreign Key error | Error returned | PASS |
| TC-OI-003 | Insert invalid product_id | Foreign Key error | Error returned | PASS |
| TC-OI-004 | Insert negative quantity | CHECK constraint error | Error returned | PASS |
| TC-OI-005 | Insert zero quantity | CHECK constraint error | Error returned | PASS |
| TC-OI-006 | Insert negative unit_price | CHECK constraint error | Error returned | PASS |
| TC-OI-007 | Insert zero unit_price | CHECK constraint error | Error returned | PASS |
| TC-OI-008 | Verify JOIN across four tables | 5 records returned | 5 records returned | PASS |

### Order Items Testing Summary

- Foreign Key constraints verified.
- Quantity validation verified.
- Unit price validation verified.
- Four-table INNER JOIN executed successfully.
- Invalid data insertion was rejected.

## Payments Table Test Results

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-PAY-001 | Insert 5 valid payments | 5 records inserted | 5 records returned | PASS |
| TC-PAY-002 | Insert invalid order_id | Foreign Key error | Error returned | PASS |
| TC-PAY-003 | Insert invalid payment_method | CHECK constraint error | Error returned | PASS |
| TC-PAY-004 | Insert invalid payment_status | CHECK constraint error | Error returned | PASS |
| TC-PAY-005 | Insert negative amount | CHECK constraint error | Error returned | PASS |
| TC-PAY-006 | Insert zero amount | CHECK constraint error | Error returned | PASS |
| TC-PAY-007 | Group payments by status | 3 status groups | 3 groups returned | PASS |

### Payments Testing Summary

- Foreign Key constraint verified.
- Payment method validation verified.
- Payment status validation verified.
- Payment amount validation verified.
- GROUP BY, COUNT and SUM queries executed successfully.
- Invalid payment data was rejected.

# BUG-DB-002 — Order Total Mismatch

**Module:** Orders / Order Items / Payments  
**Severity:** Medium  
**Priority:** High  
**Status:** Open  
**Defect Type:** Data Integrity / Business Logic

## Description
The order total amount does not match the calculated total of its order items and payment record.

## Test Data

| Field | Value |
|---|---:|
| Order ID | 3 |
| Order Total | 120.50 |
| Items Total | 241.00 |
| Payment Amount | 241.00 |
| Difference | 120.50 |

## Steps to Reproduce
1. Retrieve order ID 3 from the orders table.
2. Calculate the total amount of its order items.
3. Retrieve the related payment amount.
4. Compare all three amounts.

## Expected Result
The order total, order items total, and payment amount should be consistent.

## Actual Result
The order total is 120.50, while the order items total and payment amount are both 241.00.

## Status
Open — requires investigation and correction.