
-- Query 1: Find vendors ranked by total payment amount

SELECT
    vendor_id,
    vendor_name,
    SUM(amount) AS total_payment,
    COUNT(*) AS number_of_payments
FROM vendor_payments
WHERE payment_status = 'Paid'
GROUP BY vendor_id, vendor_name
ORDER BY total_payment DESC;


-- Query 2: Identify duplicate invoices

SELECT
    vendor_id,
    vendor_name,
    invoice_number,
    COUNT(*) AS duplicate_count
FROM vendor_payments
GROUP BY vendor_id, vendor_name, invoice_number
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


-- Query 3: Calculate total payments month-wise

SELECT
    DATE_TRUNC('month', payment_date) AS payment_month,
    SUM(amount) AS monthly_total,
    COUNT(*) AS total_payments
FROM vendor_payments
WHERE payment_status = 'Paid'
  AND payment_date IS NOT NULL
GROUP BY DATE_TRUNC('month', payment_date)
ORDER BY payment_month;


-- Query 4: Identify payments made after their due dates

SELECT
    payment_id,
    vendor_name,
    invoice_number,
    due_date,
    payment_date,
    payment_date - due_date AS days_late,
    amount
FROM vendor_payments
WHERE payment_status = 'Paid'
  AND payment_date > due_date
ORDER BY days_late DESC;

-- Query 5: Find overdue unpaid payments

SELECT
    payment_id,
    vendor_name,
    invoice_number,
    due_date,
    amount,
    payment_status
FROM vendor_payments
WHERE payment_status = 'Overdue'
ORDER BY due_date ASC;

-- Query 6: Calculate outstanding amounts by vendor

SELECT
    vendor_id,
    vendor_name,
    SUM(amount) AS outstanding_amount,
    COUNT(*) AS pending_payments
FROM vendor_payments
WHERE payment_status IN ('Pending', 'Overdue')
GROUP BY vendor_id, vendor_name
ORDER BY outstanding_amount DESC;

-- Query 7: Find the 10 highest-value payments

SELECT
    payment_id,
    vendor_name,
    invoice_number,
    amount,
    payment_status
FROM vendor_payments
ORDER BY amount DESC
LIMIT 10;

-- Query 8: Calculate department-wise spending

SELECT
    department,
    SUM(amount) AS total_spending,
    COUNT(*) AS number_of_payments
FROM vendor_payments
WHERE payment_status = 'Paid'
GROUP BY department
ORDER BY total_spending DESC;

-- Query 9: Analyse payment methods

SELECT
    payment_method,
    COUNT(*) AS number_of_payments,
    SUM(amount) AS total_amount
FROM vendor_payments
GROUP BY payment_method
ORDER BY number_of_payments DESC;

-- Query 10: Identify records with missing data

SELECT
    COUNT(*) FILTER (WHERE vendor_name IS NULL) AS missing_vendor_names,
    COUNT(*) FILTER (WHERE payment_method IS NULL) AS missing_payment_methods,
    COUNT(*) FILTER (WHERE department IS NULL) AS missing_departments,
    COUNT(*) FILTER (WHERE payment_date IS NULL) AS missing_payment_dates
FROM vendor_payments;

-- Create an index on vendor_id

CREATE INDEX idx_vendor_payments_vendor_id
ON vendor_payments(vendor_id);