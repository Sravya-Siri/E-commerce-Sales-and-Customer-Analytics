/*
===============================================================================
DDL Script: Create Staging Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'Staging' schema, dropping existing tables 
    if they already exist.
	  Run this script to re-define the DDL structure of 'Staging' Tables
===============================================================================
*/


USE EcommerceAnalytics
Go

-- Create Tables
-- Table 1: Customers
IF OBJECT_ID('staging.customers', 'U') IS NOT NULL
    DROP TABLE staging.customers;
GO
CREATE TABLE staging.customers (
		customer_id INT PRIMARY KEY,
		customer_name VARCHAR(100),
		email VARCHAR(150),
		city VARCHAR(100),
		state VARCHAR(100),
		signup_date date
 );

-- Table 2: Products
IF OBJECT_ID('staging.products', 'U') IS NOT NULL
    DROP TABLE staging.products;
GO

CREATE TABLE staging.products(
		product_id INT PRIMARY KEY,
		product_name VARCHAR(150),
		category VARCHAR(100),
		unit_price DECIMAL(10,2)
);

-- Table 3: Orders
IF OBJECT_ID('staging.orders', 'U') IS NOT NULL
    DROP TABLE staging.orders;
GO

CREATE TABLE staging.orders(		
		order_id INT PRIMARY KEY,
		customer_id INT,
		order_date DATE,
		order_status VARCHAR(30),
		);

-- Table 4: Order_Items
IF OBJECT_ID('staging.order_items', 'U') IS NOT NULL
    DROP TABLE staging.order_items;
GO

CREATE TABLE staging.order_items(
		order_item_id INT PRIMARY KEY,
		order_id INT,
		product_id INT,
		quantity INT,
		unit_price DECIMAL(10,2),
		);

--Table 5: Payments
IF OBJECT_ID('staging.payments', 'U') IS NOT NULL
    DROP TABLE staging.payments;
GO

CREATE TABLE staging.payments(
		payment_id INT PRIMARY KEY,
		order_id INT,
		payment_date DATE,
		payment_method VARCHAR(50),
		payment_status VARCHAR(30),
		amount DECIMAL(10,2),
		);

--Verifing tables
SELECT
    *
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
