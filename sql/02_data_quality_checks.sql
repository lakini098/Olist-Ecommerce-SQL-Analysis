-- =====================================================
-- PROJECT: Brazilian E-Commerce Data Analysis
-- SECTION 02: DATA QUALITY CHECKS
-- Purpose: Identify missing values, duplicate records,
-- and potential data inconsistencies.
-- =====================================================

USE ecommerce_analysis;

-- 1. Check record counts in all tables

SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'sellers', COUNT(*) FROM sellers

UNION ALL

SELECT 'products', COUNT(*) FROM products

UNION ALL

SELECT 'orders', COUNT(*) FROM orders

UNION ALL

SELECT 'order_items', COUNT(*) FROM order_items

UNION ALL

SELECT 'payments', COUNT(*) FROM payments

UNION ALL

SELECT 'reviews', COUNT(*) FROM reviews

UNION ALL

SELECT 'geolocation', COUNT(*) FROM geolocation

UNION ALL

SELECT 'category_translation', COUNT(*) FROM category_translation;



-- 2. Check missing values in customers table

SELECT
    COUNT(*) AS total_records,
    SUM(customer_id IS NULL) AS missing_customer_ids,
    SUM(customer_unique_id IS NULL) AS missing_unique_ids,
    SUM(customer_city IS NULL) AS missing_cities,
    SUM(customer_state IS NULL) AS missing_states
FROM customers;



-- 3. Check missing values in sellers table

SELECT
    COUNT(*) AS total_records,
    SUM(seller_id IS NULL) AS missing_seller_ids,
    SUM(seller_city IS NULL) AS missing_cities,
    SUM(seller_state IS NULL) AS missing_states
FROM sellers;


-- 4. Check missing values in products table

SELECT
    COUNT(*) AS total_records,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(product_category_name IS NULL) AS missing_categories,
    SUM(product_weight_g IS NULL) AS missing_weights,
    SUM(product_length_cm IS NULL) AS missing_lengths,
    SUM(product_height_cm IS NULL) AS missing_heights,
    SUM(product_width_cm IS NULL) AS missing_widths
FROM products; 



-- 5. Check missing values in orders table

SELECT
    COUNT(*) AS total_records,
    SUM(order_id IS NULL) AS missing_order_ids,
    SUM(customer_id IS NULL) AS missing_customer_ids,
    SUM(order_status IS NULL) AS missing_status,
    SUM(order_purchase_timestamp IS NULL) AS missing_purchase_dates
FROM orders;


-- 6. Check missing values in order_items table

SELECT
    COUNT(*) AS total_records,
    SUM(order_id IS NULL) AS missing_order_ids,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(seller_id IS NULL) AS missing_seller_ids,
    SUM(price IS NULL) AS missing_prices,
    SUM(freight_value IS NULL) AS missing_freight_values
FROM order_items;


-- 7. Check missing values in payments table

SELECT
    COUNT(*) AS total_records,
    SUM(order_id IS NULL) AS missing_order_ids,
    SUM(payment_type IS NULL) AS missing_payment_types,
    SUM(payment_value IS NULL) AS missing_payment_values,
    SUM(payment_installments IS NULL) AS missing_installments
FROM payments;



-- 8. Check missing values in reviews table

SELECT
    COUNT(*) AS total_records,
    SUM(review_id IS NULL) AS missing_review_ids,
    SUM(order_id IS NULL) AS missing_order_ids,
    SUM(review_score IS NULL) AS missing_review_scores
FROM reviews;


-- 9. Check missing values in geolocation table

SELECT
    COUNT(*) AS total_records,
    SUM(geolocation_zip_code_prefix IS NULL) AS missing_zip_codes,
    SUM(geolocation_lat IS NULL) AS missing_latitudes,
    SUM(geolocation_lng IS NULL) AS missing_longitudes,
    SUM(geolocation_city IS NULL) AS missing_cities,
    SUM(geolocation_state IS NULL) AS missing_states
FROM geolocation;


-- 10. Check missing values in category_translation table

SELECT
    COUNT(*) AS total_records,
    SUM(product_category_name IS NULL) AS missing_category_names,
    SUM(product_category_name_english IS NULL) AS missing_english_names
FROM category_translation;




-- =====================================================
-- MISSING VALUE ASSESSMENT SUMMARY
-- =====================================================
-- Customers: 0 missing values in checked columns
-- Sellers: 0 missing values in checked columns
-- Products: 610 missing categories and 2 missing
-- values in each of weight, length, height and width
-- Orders: 0 missing values in checked columns
-- Order Items: 0 missing values in checked columns
-- Payments: 0 missing values in checked columns
-- Reviews: 0 missing values in checked columns
-- Geolocation: 0 missing values in checked columns
-- Category Translation: 0 missing values in checked columns
--
-- Conclusion:
-- Most checked columns contain complete data.
-- Product information requires further attention.
-- =====================================================


-- 11. Check duplicate customer IDs

SELECT
    customer_id,
    COUNT(*) AS occurrence_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;



-- 12. Check duplicate seller IDs

SELECT
    seller_id,
    COUNT(*) AS occurrence_count
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;


-- 13. Check duplicate product IDs

SELECT
    product_id,
    COUNT(*) AS occurrence_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;


-- 14. Check duplicate order IDs

SELECT
    order_id,
    COUNT(*) AS occurrence_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- 15. Check duplicate review IDs

SELECT
    review_id,
    COUNT(*) AS occurrence_count
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1;




-- 16. Check duplicate product category names

SELECT
    product_category_name,
    COUNT(*) AS occurrence_count
FROM category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;



-- 17. Check duplicate geolocation combinations

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS occurrence_count
FROM geolocation
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC;


-- Geolocation:
-- Duplicate geolocation combinations were identified.
-- These repeated records were retained because they
-- are not necessarily data errors.



-- =====================================================
-- DUPLICATE RECORD CHECKS
-- =====================================================

-- 1. Check duplicate customer IDs
SELECT
    'customers' AS table_name,
    'customer_id' AS column_name,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT customer_id
    FROM customers
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

-- 2. Check duplicate seller IDs
SELECT
    'sellers',
    'seller_id',
    COUNT(*)
FROM (
    SELECT seller_id
    FROM sellers
    GROUP BY seller_id
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

-- 3. Check duplicate product IDs
SELECT
    'products',
    'product_id',
    COUNT(*)
FROM (
    SELECT product_id
    FROM products
    GROUP BY product_id
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

-- 4. Check duplicate order IDs
SELECT
    'orders',
    'order_id',
    COUNT(*)
FROM (
    SELECT order_id
    FROM orders
    GROUP BY order_id
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

-- 5. Check duplicate review IDs
SELECT
    'reviews',
    'review_id',
    COUNT(*)
FROM (
    SELECT review_id
    FROM reviews
    GROUP BY review_id
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

-- 6. Check duplicate category names
SELECT
    'category_translation',
    'product_category_name',
    COUNT(*)
FROM (
    SELECT product_category_name
    FROM category_translation
    GROUP BY product_category_name
    HAVING COUNT(*) > 1
) AS duplicates;



-- =====================================================
-- DUPLICATE ID CHECK SUMMARY
-- =====================================================
-- No duplicate IDs were found in:
-- Customers, Sellers, Products, Orders and Reviews.
-- No duplicate category names were found in
-- Category Translation.
--
-- Conclusion:
-- All checked identifiers are unique.
-- =====================================================
