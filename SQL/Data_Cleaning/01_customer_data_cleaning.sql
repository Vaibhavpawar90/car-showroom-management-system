
-- ============================================
-- CAR SHOWROOM MANAGEMENT SYSTEM
-- CUSTOMER DATA CLEANING
-- ============================================

-- STEP 1: DUPLICATE DETECTION
-- Find email addresses appearing more than once.

SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;


-- STEP 2: DUPLICATE INVESTIGATION
-- Display customer records with duplicate emails.

SELECT
    customer_id,
    customer_name,
    email,
    phone,
    city
FROM customers
WHERE email IN (
    SELECT email
    FROM customers
    GROUP BY email
    HAVING COUNT(*) > 1
)
ORDER BY email, customer_id;


-- STEP 3: REFERENCE CHECK
-- Check whether duplicate customers are linked
-- to sales or service records.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT s.sale_id) AS total_sales,
    COUNT(DISTINCT sv.service_id) AS total_services
FROM customers c
LEFT JOIN sales s
    ON c.customer_id = s.customer_id
LEFT JOIN services sv
    ON c.customer_id = sv.customer_id
WHERE c.customer_id BETWEEN 1 AND 10
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;


-- STEP 4: DUPLICATE REMOVAL
-- Remove verified duplicate customers only
-- when they are not referenced by sales or services.

DELETE FROM customers
WHERE customer_id IN (6, 7, 8, 9, 10)
AND NOT EXISTS (
    SELECT 1
    FROM sales
    WHERE sales.customer_id = customers.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM services
    WHERE services.customer_id = customers.customer_id
);


-- STEP 5: FINAL VERIFICATION
-- Check total customers and unique email addresses.

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT email) AS unique_emails
FROM customers;
