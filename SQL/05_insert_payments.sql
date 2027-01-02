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
