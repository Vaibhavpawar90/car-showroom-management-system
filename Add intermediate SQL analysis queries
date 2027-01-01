--1. top 5 expensive cars.

SELECT brand, model, price
FROM cars
ORDER BY price DESC
LIMIT 5;


--2. Cars priced above average.

SELECT brand, model, price
FROM cars
WHERE price > (SELECT AVG(price) FROM cars);

--3. Total revenue by car brand

SELECT
    c.brand,
    SUM(s.sale_price) AS total_revenue
FROM sales s
JOIN cars c ON s.car_id = c.car_id
GROUP BY c.brand
ORDER BY total_revenue DESC;

--4. customers who purchased cars.

SELECT DISTINCT
    cu.customer_name,
    cu.city
FROM customers cu
JOIN sales s ON cu.customer_id = s.customer_id;

--5. sales above 10 lakh.

SELECT
    sale_id,
    sale_price,
    sale_date
FROM sales
WHERE sale_price > 1000000
ORDER BY sale_price DESC;
