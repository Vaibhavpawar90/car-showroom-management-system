# 🚗 Car Showroom Management System

## 📌 Project Overview
A PostgreSQL-based database project designed to manage car showroom operations, maintain business records, and analyze business performance.

This project demonstrates practical SQL skills through database design, data cleaning, data validation, and business analysis.

## 🎯 Project Objectives
- Manage car inventory and availability.
- Maintain customer and employee records.
- Track vehicle sales and payments.
- Monitor vehicle servicing records.
- Analyze showroom revenue and business performance.
- Generate meaningful business insights using SQL.

## 🛠️ Technologies Used
- PostgreSQL
- SQL
- pgAdmin 4
- GitHub

## 🗄️ Database Structure

The project contains six relational tables:

| Table | Description |
|---|---|
| Cars | Vehicle inventory and details |
| Customers | Customer information |
| Employees | Employee details |
| Sales | Vehicle sales transactions |
| Payments | Customer payment records |
| Services | Vehicle service history |

## 📊 Project Summary

| Metric | Result |
|---|---:|
| Database tables | 6 |
| Total records | 67 |
| SQL analysis queries | 23 |
| Data cleaning scripts | 3 |

## 🧹 Data Cleaning & Validation
- Identified and removed duplicate customer records.
- Identified duplicate vehicle records and reviewed transaction history before cleanup.
- Checked missing and invalid values.
- Validated foreign-key relationships.
- Verified payment amounts and outstanding balances.
- Updated vehicle availability status after sales.

## 📈 SQL Analysis

The project includes 23 SQL analysis queries covering:

**Basic Analysis**
- Available cars
- Cars by brand
- Average price by fuel type
- Total sales revenue
- Employee sales performance

**Intermediate Analysis**
- Top 5 expensive cars
- Cars priced above average
- Revenue by brand
- Customers who purchased cars
- Sales above ₹10 lakh

**Advanced Analysis**
- Employee sales ranking using RANK()
- Monthly revenue analysis
- Running total of revenue
- High-value customers
- Cars that have never been sold

**Business KPIs & CTE Analysis**
- Total showroom revenue
- Average sale value
- Inventory value
- Payment collection by method
- Top customers by spending
- Monthly service revenue
- CTE-based business analysis

## 💡 SQL Concepts Demonstrated
- CREATE TABLE and INSERT
- Primary Keys and Foreign Keys
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate Functions
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- CASE Statements
- Data Cleaning and Validation

## 📁 Project Structure

```text
car-showroom-management-system/
│
├── README.md
│
└── SQL/
    ├── 01_create_tables.sql
    ├── 02_insert_cars.sql
    ├── 03_insert_customers_employees.sql
    ├── 04_insert_sales.sql
    ├── 05_insert_payments.sql
    ├── 06_insert_services.sql
    │
    ├── Analysis/
    │   ├── 01_basic_analysis.sql
    │   ├── 02_intermediate_analysis.sql
    │   ├── 03_advanced_analysis.sql
    │   ├── 04_business_kpis.sql
    │   └── 05_cte_analysis.sql
    │
    └── Data_Cleaning/
        ├── 01_customer_data_cleaning.sql
        ├── 02_car_inventory_cleaning.sql
        └── 03_final_data_validation.sql
```

## 🚀 Project Status
Core database development, data cleaning, validation, and SQL business analysis completed.

Further improvements and portfolio documentation are in progress.

## 👨‍💻 Author
**Vaibhav Maroti Pawar**

Aspiring Data Analyst

Skills: SQL | Excel | Python | Power BI

