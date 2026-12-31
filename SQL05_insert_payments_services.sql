-- =========================================
-- FILE: 05_insert_payments_services.sql
-- PURPOSE: Insert payments and services
-- =========================================


--PAYMENTS
INSERT INTO payments
(sale_id, amount, payment_method, payment_date)
VALUES
(1, 730000, 'UPI', '2026-01-05'),
(2, 1450000, 'Bank Transfer', '2026-01-08'),
(3, 500000, 'Cash', '2026-01-12'),
(3, 580000, 'UPI', '2026-01-13'),
(4, 1750000, 'Bank Transfer', '2026-01-15');



--SERVICES
INSERT INTO services
(car_id, customer_id, service_date, service_cost)
VALUES
(1, 1, '2026-02-05', 5000),
(2, 2, '2026-02-08', 8000),
(3, 3, '2026-02-12', 3500),
(4, 4, '2026-02-15', 6000);
