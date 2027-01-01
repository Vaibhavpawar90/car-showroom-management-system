
-- ============================================
-- CAR SHOWROOM MANAGEMENT SYSTEM
-- CAR INVENTORY DATA CLEANING
-- ============================================

-- STEP 1: DUPLICATE DETECTION
-- Identify repeated brand, model and year combinations.

SELECT
    brand,
    model,
    year,
    COUNT(*) AS duplicate_count
FROM cars
GROUP BY brand, model, year
HAVING COUNT(*) > 1;


-- STEP 2: DUPLICATE INVESTIGATION
-- Display all records belonging to duplicate groups.

SELECT
    car_id,
    brand,
    model,
    year,
    price,
    fuel_type,
    status
FROM cars
WHERE (brand, model, year) IN (
    SELECT brand, model, year
    FROM cars
    GROUP BY brand, model, year
    HAVING COUNT(*) > 1
)
ORDER BY brand, model, car_id;


-- STEP 3: REFERENCE CHECK
-- Check sales and service relationships.

SELECT
    c.car_id,
    c.brand,
    c.model,
    c.price,
    COUNT(DISTINCT s.sale_id) AS total_sales,
    COUNT(DISTINCT sv.service_id) AS total_services
FROM cars c
LEFT JOIN sales s ON c.car_id = s.car_id
LEFT JOIN services sv ON c.car_id = sv.car_id
GROUP BY c.car_id, c.brand, c.model, c.price
ORDER BY c.car_id;


-- STEP 4: DUPLICATE REMOVAL
-- Remove only verified, unused duplicate records.

DELETE FROM cars
WHERE car_id IN (9, 11, 16, 19, 21, 23)
AND NOT EXISTS (
    SELECT 1
    FROM sales
    WHERE sales.car_id = cars.car_id
)
AND NOT EXISTS (
    SELECT 1
    FROM services
    WHERE services.car_id = cars.car_id
);


-- STEP 5: FINAL VERIFICATION
-- Check total inventory records.

SELECT COUNT(*) AS total_cars
FROM cars;

-- Check remaining repeated brand/model/year groups.

SELECT
    brand,
    model,
    year,
    COUNT(*) AS duplicate_count
FROM cars
GROUP BY brand, model, year
HAVING COUNT(*) > 1;
