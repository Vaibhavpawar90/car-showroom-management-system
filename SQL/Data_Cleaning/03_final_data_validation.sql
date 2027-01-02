-- CAR SHOWROOM MANAGEMENT SYSTEM
-- FINAL DATA VALIDATION

-- 1. Check missing car information
SELECT
    COUNT(*) FILTER (WHERE brand IS NULL) AS missing_brand,
    COUNT(*) FILTER (WHERE model IS NULL) AS missing_model,
    COUNT(*) FILTER (WHERE price IS NULL) AS missing_price,
    COUNT(*) FILTER (WHERE fuel_type IS NULL) AS missing_fuel_type,
    COUNT(*) FILTER (WHERE status IS NULL) AS missing_status
FROM cars;

-- 2. Check duplicate customer phone numbers
SELECT phone, COUNT(*) AS duplicate_count
FROM customers
WHERE phone IS NOT NULL
GROUP BY phone
HAVING COUNT(*) > 1;

-- 3. Validate employee records
SELECT
    COUNT(*) FILTER (WHERE employee_name IS NULL) AS missing_name,
    COUNT(*) FILTER (WHERE designation IS NULL) AS missing_designation,
    COUNT(*) FILTER (WHERE salary IS NULL) AS missing_salary,
    COUNT(*) FILTER (WHERE salary <= 0) AS invalid_salary
FROM employees;

-- 4. Validate service records
SELECT
    COUNT(*) AS total_services,
    COUNT(*) FILTER (WHERE car_id IS NULL) AS missing_car_id,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE service_date IS NULL) AS missing_date,
    COUNT(*) FILTER (WHERE service_cost IS NULL) AS missing_cost,
    COUNT(*) FILTER (WHERE service_cost <= 0) AS invalid_cost
FROM services;

-- 5. Validate payment records
SELECT
    COUNT(*) AS total_payments,
    COUNT(*) FILTER (WHERE sale_id IS NULL) AS missing_sale_id,
    COUNT(*) FILTER (WHERE amount IS NULL) AS missing_amount,
    COUNT(*) FILTER (WHERE amount <= 0) AS invalid_amount,
    COUNT(*) FILTER (WHERE payment_method IS NULL) AS missing_method,
    COUNT(*) FILTER (WHERE payment_date IS NULL) AS missing_date
FROM payments;

-- 6. Check outstanding payment balances
SELECT
    s.sale_id,
    s.sale_price,
    COALESCE(SUM(p.amount), 0) AS total_paid,
    s.sale_price - COALESCE(SUM(p.amount), 0) AS balance
FROM sales s
LEFT JOIN payments p ON s.sale_id = p.sale_id
GROUP BY s.sale_id, s.sale_price
ORDER BY s.sale_id;

-- 7. Validate sales relationships
SELECT s.sale_id
FROM sales s
LEFT JOIN cars c ON s.car_id = c.car_id
LEFT JOIN customers cu ON s.customer_id = cu.customer_id
LEFT JOIN employees e ON s.employee_id = e.employee_id
WHERE c.car_id IS NULL
   OR cu.customer_id IS NULL
   OR e.employee_id IS NULL;

-- 8. Final table record counts
SELECT 'Cars' AS table_name, COUNT(*) AS total_records FROM cars
UNION ALL
SELECT 'Customers', COUNT(*) FROM customers
UNION ALL
SELECT 'Employees', COUNT(*) FROM employees
UNION ALL
SELECT 'Sales', COUNT(*) FROM sales
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments
UNION ALL
SELECT 'Services', COUNT(*) FROM services;
