-- =====================================================
-- PROJECT: Brazilian E-Commerce Data Analysis
-- DATASET: Olist E-Commerce Dataset
-- DATABASE: ecommerce_analysis
-- TOOL: MySQL 8.0
-- =====================================================

-- SECTION 01: DATA EXPLORATION
-- Purpose: Explore the database tables and understand
-- the structure and contents of the dataset.


-- 1. Select the project database
USE ecommerce_analysis;

-- 2. Display all tables in the database
SHOW TABLES;

-- 3. Check the structure of the customers table
DESCRIBE customers;

-- 4. Check the structure of the orders table
DESCRIBE orders;

-- 5. Check the structure of the order_items table
DESCRIBE order_items;

-- 6. Check the structure of the products table
DESCRIBE products;

-- 7. Check the structure of the payments table
DESCRIBE payments;

-- 8. Check the structure of the reviews table
DESCRIBE reviews;

-- 9. Check the structure of the sellers table
DESCRIBE sellers;
