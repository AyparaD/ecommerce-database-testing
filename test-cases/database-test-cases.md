# Database Test Cases — E-commerce

## TC-DB-001: Verify Customer Insertion
**Objective:** Verify that valid customer records can be inserted into the database.

**Test Data:** Valid first name, last name, email and city.

**Expected Result:** Customer record should be successfully inserted.

**Status:** PASS

## TC-DB-002: Verify Duplicate Email Restriction
**Objective:** Verify that the database does not allow duplicate email addresses.

**Test Data:** Existing email: `ali@gmail.com`

**Expected Result:** Database should reject the duplicate email.

**Status:** PASS

## TC-DB-003: Verify NOT NULL Constraint
**Objective:** Verify that the first_name field cannot be NULL.

**Test Data:** `first_name = NULL`

**Expected Result:** Database should reject the record.

**Status:** PASS

## TC-DB-004: Verify Invalid Email Format
**Objective:** Verify whether the database validates email format.

**Test Data:** `invalid-email`

**Expected Result:** Invalid email should be rejected.

**Status:** NOT EXECUTED

## TC-DB-005: Verify Customer Count
**Objective:** Verify the total number of customer records.

**Expected Result:** The database should return 5 customers.

**Status:** NOT EXECUTED


## Advanced SQL Test Scenarios

### Aggregation and Business Logic

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| TC-ADV-001 | Count orders by customer | Order count per customer is displayed |
| TC-ADV-002 | Calculate total order amount per customer | Correct total amount is returned |
| TC-ADV-003 | Categorize orders using CASE WHEN | Orders are assigned to the correct category |
| TC-ADV-004 | Group payments by payment status | Payment counts and amounts are aggregated correctly |
| TC-ADV-005 | Filter grouped results using HAVING | Only groups matching the condition are returned |
| TC-ADV-006 | Find products priced above average | Only products above the average price are returned |
| TC-ADV-007 | Find orders without completed payments | Orders without completed payments are identified |
| TC-ADV-008 | Calculate order item subtotals | Quantity multiplied by unit price is calculated correctly |

### Data Integrity and Validation

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| TC-ADV-009 | Check NULL values in all tables | Unexpected NULL values are identified |
| TC-ADV-010 | Check duplicate customer emails | No duplicate emails are returned |
| TC-ADV-011 | Check duplicate product names | Duplicate product names are identified if present |
| TC-ADV-012 | Check duplicate payments per order | Duplicate payment records are identified |
| TC-ADV-013 | Validate foreign key relationships | No orphan records are returned |
| TC-ADV-014 | Find customers without orders | Customers without orders are identified |
| TC-ADV-015 | Compare order totals with item and payment totals | Any amount mismatch is identified |

### Boundary and Negative Testing

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| TC-ADV-016 | Insert minimum valid product price (0.01) | Record is accepted |
| TC-ADV-017 | Insert maximum NUMERIC(10,2) price | Record is accepted |
| TC-ADV-018 | Insert a price exceeding NUMERIC(10,2) limit | Database rejects the record |
| TC-ADV-019 | Insert zero order total | Record is accepted |
| TC-ADV-020 | Insert negative order total | Database rejects the record |
| TC-ADV-021 | Insert zero order item quantity | Database rejects the record |
| TC-ADV-022 | Insert negative payment amount | Database rejects the record |