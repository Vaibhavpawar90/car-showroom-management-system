-- 1. Display all available cars
SELECT *
FROM cars
WHERE status = 'Available';


-- 2. Count cars by brand
SELECT
    brand,
    COUNT(*) AS total_cars
FROM cars
GROUP BY brand
ORDER BY total_cars DESC;


-- 3. Average price of cars by fuel type
SELECT
    fuel_type,
    ROUND(AVG(price), 2) AS average_price
FROM cars
GROUP BY fuel_type;


-- 4. Total revenue from car sales
SELECT
    SUM(sale_price) AS total_revenue
FROM sales;


-- 5. Total sales by employee
SELECT
    e.employee_name,
    COUNT(s.sale_id) AS total_sales,
    SUM(s.sale_price) AS total_revenue
FROM employees e
JOIN sales s
    ON e.employee_id = s.employee_id
GROUP BY e.employee_name
ORDER BY total_revenue DESC;
