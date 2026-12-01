
CREATE TABLE vendor_payments (
    payment_id VARCHAR(10) PRIMARY KEY,
    vendor_id VARCHAR(10),
    vendor_name VARCHAR(100),
    invoice_number VARCHAR(20),
    invoice_date DATE,
    due_date DATE,
    payment_date DATE,
    amount NUMERIC(12, 2),
    currency VARCHAR(3),
    payment_status VARCHAR(20),
    payment_method VARCHAR(30),
    department VARCHAR(50)
);

