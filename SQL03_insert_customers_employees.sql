
-- =========================================
-- FILE: 03_insert_customers_employees.sql
-- PURPOSE: Insert customers and employees
-- =========================================

-- CUSTOMERS
INSERT INTO customers
(customer_name, phone, email, city)
VALUES
('Rahul Sharma', '9876543210', 'rahul@gmail.com', 'Pune'),
('Priya Patil', '9876543211', 'priya@gmail.com', 'Mumbai'),
('Amit Joshi', '9876543212', 'amit@gmail.com', 'Nashik'),
('Sneha More', '9876543213', 'sneha@gmail.com', 'Pune'),
('Karan Singh', '9876543214', 'karan@gmail.com', 'Nagpur'),
('Pooja Desai', '9876543215', 'pooja@gmail.com', 'Pune'),
('Rohit Kulkarni', '9876543216', 'rohit@gmail.com', 'Mumbai'),
('Neha Shah', '9876543217', 'neha@gmail.com', 'Nashik'),
('Akash Kumar', '9876543218', 'akash@gmail.com', 'Aurangabad'),
('Riya Pawar', '9876543219', 'riya@gmail.com', 'Pune'),
('Vikas Jadhav', '9876543220', 'vikas@gmail.com', 'Kolhapur'),
('Anjali More', '9876543221', 'anjali@gmail.com', 'Mumbai'),
('Sagar Patil', '9876543222', 'sagar@gmail.com', 'Pune'),
('Meera Joshi', '9876543223', 'meera@gmail.com', 'Nagpur'),
('Nikhil Sharma', '9876543224', 'nikhil@gmail.com', 'Nashik'),
('Kavita Deshmukh', '9876543225', 'kavita@gmail.com', 'Pune'),
('Aditya Singh', '9876543226', 'aditya@gmail.com', 'Mumbai'),
('Snehal Pawar', '9876543227', 'snehal@gmail.com', 'Kolhapur'),
('Omkar Shinde', '9876543228', 'omkar@gmail.com', 'Pune'),
('Isha Kulkarni', '9876543229', 'isha@gmail.com', 'Nagpur');

-- EMPLOYEES
INSERT INTO employees
(employee_name, designation, salary)
VALUES
('Akash Verma', 'Sales Manager', 50000),
('Neha Sharma', 'Sales Executive', 30000),
('Rohan Patil', 'Sales Executive', 28000),
('Pooja Desai', 'Sales Executive', 32000),
('Amit Kumar', 'Service Manager', 45000),
('Sneha Shah', 'Accountant', 35000),
('Karan Joshi', 'Sales Executive', 29000),
('Priya More', 'HR Manager', 40000);
