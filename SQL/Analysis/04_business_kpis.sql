--1 - total showroom revenue.

SELECT
    COUNT(*) AS total_sales,
    SUM(sale_price) AS total_revenue,
    ROUND(AVG(sale_price), 2) AS average_sale_value
FROM sales;

--2 - total inventory value.

SELECT
    COUNT(*) AS total_cars,
    SUM(price) AS total_inventory_value,
    ROUND(AVG(price), 2) AS average_car_price
FROM cars;

--3 - payment collection by method.

SELECT
    payment_method,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_collected
FROM payments
GROUP BY payment_method
ORDER BY total_collected DESC;

--4 - top 5 customers by spending.

SELECT
    cu.customer_name,
    cu.city,
    SUM(s.sale_price) AS total_spending
FROM customers cu
JOIN sales s
    ON cu.customer_id = s.customer_id
GROUP BY cu.customer_id, cu.customer_name, cu.city
ORDER BY total_spending DESC
LIMIT 5;

--5 - service revenue by month.

SELECT
    DATE_TRUNC('month', service_date)::DATE AS service_month,
    COUNT(*) AS total_services,
    SUM(service_cost) AS service_revenue
FROM services
GROUP BY DATE_TRUNC('month', service_date)
ORDER BY service_month;
