

-- =====================================================
-- PROJECT: Brazilian E-Commerce Data Analysis
-- DATASET: Olist E-Commerce Dataset
-- DATABASE: ecommerce_analysis
-- TOOL: MySQL 8.0
-- =====================================================

-- SECTION 03: BASIC DATA ANALYSIS
-- Purpose: Analyse overall orders, revenue and
-- customer activity to understand business performance.
-- =====================================================

USE ecommerce_analysis;

-- =====================================================
-- QUERY 01: TOTAL NUMBER OF ORDERS
-- Purpose: Calculate the total number of orders.
-- =====================================================

SELECT
    COUNT(*) AS total_orders
FROM orders;



-- =====================================================
-- QUERY 02: TOTAL REVENUE
-- Purpose: Calculate total revenue from product prices.
-- Note: Excludes freight charges.
-- =====================================================

SELECT
    ROUND(SUM(price), 2) AS total_revenue
FROM order_items;



-- =====================================================
-- QUERY 03: AVERAGE ORDER VALUE (AOV)
-- Purpose: Calculate the average product value per order.
-- Note: Excludes freight charges.
-- =====================================================

SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_totals;




-- =====================================================
-- QUERY 04: TOTAL NUMBER OF CUSTOMERS
-- Purpose: Calculate the number of unique customers.
-- =====================================================

SELECT
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers;



-- =====================================================
-- QUERY 05: TOTAL NUMBER OF PRODUCTS SOLD
-- Purpose: Calculate the total quantity of items sold.
-- =====================================================

SELECT
    COUNT(*) AS total_items_sold
FROM order_items;




-- =====================================================
-- QUERY 06: TOTAL NUMBER OF SELLERS
-- Purpose: Calculate the total number of unique sellers.
-- =====================================================

SELECT
    COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers;



-- =====================================================
-- QUERY 07: ORDER DATE RANGE
-- Purpose: Identify the first and last order dates.
-- =====================================================

SELECT
    MIN(order_purchase_timestamp) AS first_order_date,
    MAX(order_purchase_timestamp) AS last_order_date
FROM orders;


-- =====================================================
-- QUERY 08: ORDERS BY YEAR
-- Purpose: Analyse the number of orders placed each year.
-- =====================================================

SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    COUNT(*) AS total_orders
FROM orders
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY order_year;


-- =====================================================
-- QUERY 09: MONTHLY ORDERS
-- Purpose: Analyse the number of orders placed each month.
-- =====================================================

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY order_month;



-- Monthly Orders Insights:
-- November 2017 recorded the highest number of orders
-- with 7,544 orders.
-- Order activity increased considerably during 2017.
-- September and October 2018 have unusually low counts
-- because the dataset ends in October 2018.



-- =====================================================
-- QUERY 10: MONTHLY REVENUE
-- Purpose: Analyse monthly product revenue.
-- Note: Excludes freight charges.
-- =====================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY order_month;



-- Monthly Revenue Insights:
-- November 2017 recorded the highest monthly revenue
-- of R$1,010,271.37.
-- Revenue remained strong throughout early 2018.
-- September 2018 recorded only R$145.00.
-- October 2018 had no matching order-item records
-- in this revenue calculation.
-- Revenue excludes freight charges.



-- =====================================================
-- QUERY 11: HIGHEST REVENUE MONTH
-- Purpose: Identify the month with the highest revenue.
-- =====================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY monthly_revenue DESC
LIMIT 1;




-- =====================================================
-- QUERY 12: AVERAGE ITEMS PER ORDER
-- Purpose: Calculate the average number of items
-- purchased per order.
-- =====================================================

SELECT
    ROUND(AVG(item_count), 2) AS avg_items_per_order
FROM (
    SELECT
        order_id,
        COUNT(*) AS item_count
    FROM order_items
    GROUP BY order_id
) AS order_item_counts;



-- =====================================================
-- QUERY 13: ORDERS BY STATUS
-- Purpose: Analyse the distribution of order statuses.
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- Order Status Insights:
-- Delivered orders represent 97.02% of all orders.
-- Canceled orders represent only 0.63%.
-- Most orders in the dataset were successfully delivered.


-- =====================================================
-- QUERY 14: TOP 10 PRODUCT CATEGORIES BY ORDERS
-- Purpose: Identify the most popular product categories.
-- =====================================================

SELECT
    ct.product_category_name_english AS category,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_orders DESC
LIMIT 10;



-- Product Category Insights:
-- bed_bath_table is the most popular category,
-- appearing in 9,417 distinct orders.
-- health_beauty ranks second with 8,836 orders.
-- sports_leisure ranks third with 7,720 orders.




-- =====================================================
-- QUERY 15: TOP 10 PRODUCT CATEGORIES BY REVENUE
-- Purpose: Identify the highest-revenue categories.
-- Note: Excludes freight charges.
-- =====================================================

SELECT
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;


-- Product Category Revenue Insights:
-- health_beauty generates the highest revenue
-- with R$1,258,681.34.
-- watches_gifts ranks second with R$1,205,005.68.
-- bed_bath_table ranks third with R$1,036,988.68.
-- The most popular category by orders is not
-- necessarily the highest-revenue category.



-- =====================================================
-- QUERY 16: ORDERS BY PAYMENT TYPE
-- Purpose: Analyse customer payment preferences.
-- =====================================================

SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments
GROUP BY payment_type
ORDER BY total_orders DESC;



-- Payment Method Insights:
-- Credit cards are the most frequently used payment method,
-- appearing in 76,505 distinct orders.
-- Credit card payments generated R$12,542,084.19.
-- Boleto is the second most frequently used method.
-- Only 3 payment records have an undefined payment type.


-- =====================================================
-- QUERY 17: AVERAGE PAYMENT VALUE BY PAYMENT TYPE
-- Purpose: Compare average payment values.
-- =====================================================

SELECT
    payment_type,
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM payments
GROUP BY payment_type
ORDER BY average_payment_value DESC;


-- Average Payment Insights:
-- Credit cards have the highest average payment value
-- at R$163.32.
-- Boleto ranks second at R$145.03.
-- Debit cards have an average payment value of R$142.57.
-- Vouchers have the lowest average at R$65.70.



-- =====================================================
-- QUERY 18: REPEAT CUSTOMER ANALYSIS
-- Purpose: Identify customers who placed multiple orders.
-- =====================================================

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY customer_unique_id
) AS customer_orders;


-- Repeat Customer Insights:
-- Out of 96,096 unique customers, 2,997 placed
-- more than one order.
-- The repeat customer rate is only 3.12%.
-- This indicates an opportunity to improve
-- customer retention and encourage repeat purchases.


-- =====================================================
-- QUERY 19: REVENUE FROM REPEAT VS ONE-TIME CUSTOMERS
-- Purpose: Compare spending between customer groups.
-- =====================================================

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        o.order_id,
        SUM(oi.price) AS order_value
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id, o.order_id
),
customer_summary AS (
    SELECT
        customer_unique_id,
        COUNT(*) AS order_count,
        SUM(order_value) AS total_spent
    FROM customer_orders
    GROUP BY customer_unique_id
)
SELECT
    CASE
        WHEN order_count > 1 THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(SUM(total_spent), 2) AS total_revenue,
    ROUND(AVG(total_spent), 2) AS average_customer_spending
FROM customer_summary
GROUP BY customer_type;


-- Customer Spending Insights:
-- One-time customers generate R$12,828,351.84.
-- Repeat customers generate R$763,291.86.
-- Repeat customers spend an average of R$262.03.
-- One-time customers spend an average of R$138.67.
-- Repeat customers spend approximately 1.89 times
-- more on average than one-time customers.
-- Improving customer retention may increase revenue.

-- =====================================================
-- QUERY 20: AVERAGE CUSTOMER REVIEW SCORE
-- Purpose: Measure overall customer satisfaction.
-- =====================================================

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score,
    COUNT(*) AS total_reviews
FROM reviews;



-- =====================================================
-- QUERY 21: REVIEW SCORE DISTRIBUTION
-- Purpose: Understand the distribution of customer ratings.
-- =====================================================

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews),
        2
    ) AS percentage
FROM reviews
GROUP BY review_score
ORDER BY review_score DESC;

-- INSIGHT:
-- 57.83% of customers gave 5-star ratings.
-- 77.14% gave positive ratings (4 or 5 stars).
-- 14.62% gave negative ratings (1 or 2 stars).
-- Overall customer satisfaction is positive, although
-- negative reviews indicate areas for improvement.



-- =====================================================
-- QUERY 22: REVIEW SCORES BY ORDER STATUS
-- Purpose: Compare customer satisfaction across
-- different order statuses.
-- =====================================================

SELECT
    o.order_status,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders o
JOIN reviews r
    ON o.order_id = r.order_id
GROUP BY o.order_status
ORDER BY average_review_score DESC;

-- INSIGHT:
-- Delivered orders received the highest average review
-- score of 4.16 across 95,608 reviews.
-- Processing orders received the lowest average score
-- of 1.28.
-- Unsuccessful or incomplete order statuses generally
-- had lower ratings than delivered orders.
-- This suggests an association between successful
-- delivery and higher customer satisfaction.



-- =====================================================
-- QUERY 23: TOP 10 BEST-RATED PRODUCT CATEGORIES
-- Purpose: Identify product categories with the
-- highest average customer review scores.
-- =====================================================

SELECT
    COALESCE(p.product_category_name, 'Unknown Category')
        AS product_category,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM reviews r
JOIN orders o
    ON r.order_id = o.order_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY product_category
HAVING COUNT(r.review_id) >= 50
ORDER BY average_review_score DESC
LIMIT 10;


-- INSIGHT:
-- livros_interesse_geral received the highest average
-- review score of 4.45 across 549 reviews.
-- malas_acessorios had the highest review volume
-- among the top 10 categories, with 1,086 reviews.
-- All 10 categories achieved average ratings above 4.20,
-- indicating generally positive customer satisfaction.



-- =====================================================
-- QUERY 24: TOP 10 LOWEST-RATED PRODUCT CATEGORIES
-- Purpose: Identify product categories with the
-- lowest average customer review scores.
-- =====================================================

SELECT
    COALESCE(p.product_category_name, 'Unknown Category')
        AS product_category,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM reviews r
JOIN orders o
    ON r.order_id = o.order_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY product_category
HAVING COUNT(r.review_id) >= 50
ORDER BY average_review_score ASC
LIMIT 10;


-- INSIGHT:
-- moveis_escritorio received the lowest average review
-- score of 3.49 across 1,677 reviews.
-- cama_mesa_banho had 10,954 reviews with an average
-- score of 3.90.
-- moveis_decoracao had 8,213 reviews with an average
-- score of 3.91.
-- These results highlight office furniture as a category
-- that may need customer experience improvements.




-- =====================================================
-- QUERY 25: AVERAGE DELIVERY TIME
-- Purpose: Analyse the average time taken to deliver
-- orders to customers.
-- =====================================================

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ), 2
    ) AS average_delivery_days,
    COUNT(*) AS total_delivered_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
  
  -- INSIGHT:
-- The average delivery time was 12.50 days
-- across 96,470 delivered orders.
-- Reducing delivery time could help improve
-- the overall customer experience.




-- =====================================================
-- QUERY 26: ACTUAL VS ESTIMATED DELIVERY TIME
-- Purpose: Compare actual delivery dates with
-- estimated delivery dates.
-- =====================================================

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_estimated_delivery_date,
                order_delivered_customer_date
            )
        ), 2
    ) AS average_days_earlier_than_estimate
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;
  
  -- INSIGHT:
-- Orders were delivered an average of 11.88 days
-- earlier than their estimated delivery dates.
-- This indicates generally strong delivery performance.
-- However, individual late deliveries still need attention.




-- =====================================================
-- QUERY 27: LATE DELIVERY ANALYSIS
-- Purpose: Identify late deliveries and calculate
-- the percentage of late orders.
-- =====================================================

SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date >
                 order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_deliveries,
    ROUND(
        SUM(
            CASE
                WHEN order_delivered_customer_date >
                     order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;
  
-- INSIGHT:
-- Out of 96,470 delivered orders, 7,826 were late.
-- The late delivery rate was 8.11%.
-- Approximately 91.89% of orders were delivered
-- on time or earlier.
-- Reducing late deliveries could further improve
-- customer satisfaction.




  -- =====================================================
-- QUERY 28: REVIEW SCORES BY DELIVERY PERFORMANCE
-- Purpose: Compare customer ratings for late and
-- on-time or early deliveries.
-- =====================================================

SELECT
    CASE
        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date
        THEN 'Late Delivery'
        ELSE 'On Time or Early'
    END AS delivery_status,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders o
JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status
ORDER BY average_review_score DESC;

-- INSIGHT:
-- On-time or early deliveries received an average
-- review score of 4.30 across 87,968 reviews.
-- Late deliveries received a lower average score
-- of 2.57 across 7,632 reviews.
-- This indicates a strong association between
-- delivery performance and customer satisfaction.




-- =====================================================
-- QUERY 29: AVERAGE DELIVERY TIME BY CUSTOMER STATE
-- Purpose: Compare delivery performance across
-- different customer states.
-- =====================================================

SELECT
    c.customer_state,
    COUNT(o.order_id) AS total_delivered_orders,
    ROUND(
        AVG(
            DATEDIFF(
                o.order_delivered_customer_date,
                o.order_purchase_timestamp
            )
        ), 2
    ) AS average_delivery_days
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days DESC;


-- INSIGHT:
-- RR recorded the longest average delivery time
-- at 29.34 days, followed by AP at 27.18 days.
-- SP recorded the fastest average delivery time
-- at 8.70 days across 40,494 delivered orders.
-- This highlights significant regional differences
-- in delivery performance.





-- =====================================================
-- QUERY 30: TOP 10 CUSTOMER STATES BY ORDER COUNT
-- Purpose: Identify the states generating the
-- highest number of customer orders.
-- =====================================================

SELECT
    c.customer_state,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 10;

-- INSIGHT:
-- SP generated the highest number of orders (41,746),
-- followed by RJ (12,852) and MG (11,635).
-- This indicates that customer demand is concentrated
-- in these major Brazilian states.




-- =====================================================
-- QUERY 31: REVENUE BY CUSTOMER STATE
-- Purpose: Identify the states generating the
-- highest total revenue.
-- =====================================================

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;


-- INSIGHT:
-- SP generated the highest revenue with R$5,202,955.05,
-- followed by RJ with R$1,824,092.67 and MG with
-- R$1,585,308.03.
-- The results show that revenue is heavily concentrated
-- in Brazil's major southeastern states.




-- =====================================================
-- QUERY 32: AVERAGE ORDER VALUE BY CUSTOMER STATE
-- Purpose: Compare average customer spending per
-- order across Brazilian states.
-- =====================================================

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY average_order_value DESC;


-- INSIGHT:
-- PB recorded the highest average order value at R$216.67.
-- AP and AC followed with R$198.15 and R$197.32.
-- SP recorded the lowest average order value at R$125.75,
-- despite generating the highest total revenue.
-- This shows differences in customer spending patterns
-- across Brazilian states.



-- =====================================================
-- QUERY 33: TOP 10 SELLERS BY REVENUE
-- Purpose: Identify the highest-revenue sellers.
-- =====================================================

SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY total_revenue DESC
LIMIT 10;


-- INSIGHT:
-- Seller 4869f7a5... generated the highest revenue
-- of R$229,472.63.
-- Seller 4a3ca931... recorded the highest order
-- volume (1,806) and sold 1,987 items.
-- This demonstrates differences in seller sales
-- performance and revenue generation.




-- =====================================================
-- QUERY 34: TOP 10 SELLERS BY REVENUE AND LOCATION
-- Purpose: Identify the locations of the
-- highest-revenue sellers.
-- =====================================================

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;


-- INSIGHT:
-- The highest-revenue seller is located in Guariba, SP,
-- generating R$229,472.63.
-- Lauro de Freitas, BA, has the second-highest seller
-- revenue of R$222,776.05.
-- 8 of the top 10 sellers are located in São Paulo state,
-- highlighting its importance as a seller location.



-- =====================================================
-- QUERY 35: SELLER PERFORMANCE BY STATE
-- Purpose: Compare seller count, order volume and
-- average revenue per seller across states.
-- =====================================================

SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS total_sellers,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT s.seller_id), 2
    ) AS average_revenue_per_seller
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY average_revenue_per_seller DESC;

-- QUERY 35 INSIGHTS:
-- São Paulo dominates seller activity and revenue, with
-- 1,849 sellers and R$8.75 million in revenue.
-- Paraná ranks second in total seller revenue.
-- Maranhão has the highest average revenue per seller,
-- but this is based on only one seller.
-- Seller revenue performance varies across states.
