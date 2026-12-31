-- Project: Car Showroom Management System
-- Database: PostgreSQL

CREATE TABLE cars (
    car_id SERIAL PRIMARY KEY,
    brand VARCHAR(50),
    model VARCHAR(50),
    year INT,
    price NUMERIC(12,2),
    fuel_type VARCHAR(20),
    status VARCHAR(20) DEFAULT 'Available'
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    designation VARCHAR(50),
    salary NUMERIC(10,2)
);

CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    car_id INT REFERENCES cars(car_id),
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    sale_date DATE NOT NULL,
    sale_price NUMERIC(12,2) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    sale_id INT REFERENCES sales(sale_id),
    amount NUMERIC(12,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_date DATE NOT NULL
);

CREATE TABLE services (
    service_id SERIAL PRIMARY KEY,
    car_id INT REFERENCES cars(car_id),
    customer_id INT REFERENCES customers(customer_id),
    service_date DATE NOT NULL,
    service_cost NUMERIC(10,2)
);
