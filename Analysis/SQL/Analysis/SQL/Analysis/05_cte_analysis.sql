--1 - find employees with revenue above average.

WITH employee_revenue AS (
    SELECT
        e.employee_id,
        e.employee_name,
        SUM(s.sale_price) AS total_revenue
    FROM employees e
    JOIN sales s
        ON e.employee_id = s.employee_id
    GROUP BY e.employee_id, e.employee_name
)
SELECT *
FROM employee_revenue
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM employee_revenue
);



--2 - find the top-selling car brand.

WITH brand_sales AS (
    SELECT
        c.brand,
        COUNT(s.sale_id) AS total_sales,
        SUM(s.sale_price) AS revenue
    FROM cars c
    JOIN sales s ON c.car_id = s.car_id
    GROUP BY c.brand
)
SELECT *
FROM brand_sales
ORDER BY revenue DESC
LIMIT 1;


--3 - monthly revenue using CTE.

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', sale_date)::DATE AS month,
        SUM(sale_price) AS revenue
    FROM sales
    GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT *
FROM monthly_sales
ORDER BY month;
