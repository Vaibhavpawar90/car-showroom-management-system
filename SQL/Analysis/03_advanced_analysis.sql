--1 – Rank employees by sales revenue.

SELECT
    e.employee_name,
    SUM(s.sale_price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(s.sale_price) DESC
    ) AS sales_rank
FROM employees e
JOIN sales s
    ON e.employee_id = s.employee_id
GROUP BY e.employee_name;

--2 - monthly sales revenue.

SELECT
    DATE_TRUNC('month', sale_date)::DATE AS sales_month,
    SUM(sale_price) AS monthly_revenue
FROM sales
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY sales_month;

--3 - running total of sales.

SELECT
    sale_id,
    sale_date,
    sale_price,
    SUM(sale_price) OVER (
        ORDER BY sale_date, sale_id
    ) AS running_revenue
FROM sales;

--4 - customers who spend more than 10 lakh.

SELECT
    cu.customer_name,
    SUM(s.sale_price) AS total_spent
FROM customers cu
JOIN sales s
    ON cu.customer_id = s.customer_id
GROUP BY cu.customer_name
HAVING SUM(s.sale_price) > 1000000
ORDER BY total_spent DESC;


--5 - cars that have never been sold.

SELECT
    c.car_id,
    c.brand,
    c.model,
    c.price
FROM cars c
LEFT JOIN sales s
    ON c.car_id = s.car_id
WHERE s.sale_id IS NULL;
