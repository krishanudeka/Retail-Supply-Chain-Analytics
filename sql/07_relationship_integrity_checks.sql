-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 07_relationship_integrity_checks.sql
-- Purpose: Validate relationships and referential integrity after normalization
-- ============================================================

USE retail_sales_analytics;

-- ============================================================
-- 1. Final table row counts
-- ============================================================

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'locations', COUNT(*) FROM locations
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'stg_global_superstore', COUNT(*) FROM stg_global_superstore;

-- ============================================================
-- 2. Check orphan orders without matching customer
-- Expected result: 0
-- ============================================================

SELECT 
    COUNT(*) AS orders_without_customer
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- ============================================================
-- 3. Check orphan orders without matching location
-- Expected result: 0
-- ============================================================

SELECT 
    COUNT(*) AS orders_without_location
FROM orders o
LEFT JOIN locations l
    ON o.location_id = l.location_id
WHERE l.location_id IS NULL;

-- ============================================================
-- 4. Check orphan products without matching category
-- Expected result: 0
-- ============================================================

SELECT 
    COUNT(*) AS products_without_category
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_id IS NULL;

-- ============================================================
-- 5. Check order_items without matching order
-- Expected result: 0
-- ============================================================

SELECT 
    COUNT(*) AS order_items_without_order
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- ============================================================
-- 6. Check order_items without matching product
-- Expected result: 0
-- ============================================================

SELECT 
    COUNT(*) AS order_items_without_product
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- ============================================================
-- 7. Check whether final fact table matches staging row count
-- Expected: row_difference = 0
-- ============================================================

SELECT
    (SELECT COUNT(*) FROM stg_global_superstore) AS staging_rows,
    (SELECT COUNT(*) FROM order_items) AS order_item_rows,
    (SELECT COUNT(*) FROM stg_global_superstore) - 
    (SELECT COUNT(*) FROM order_items) AS row_difference;

-- ============================================================
-- 8. Preview normalized joined dataset
-- This confirms the relationships work in a business-readable way
-- ============================================================

SELECT
    oi.row_id,
    o.order_id,
    o.order_date,
    o.ship_date,
    c.customer_name,
    c.segment,
    p.product_name,
    cat.category,
    cat.sub_category,
    l.country,
    l.region,
    l.market,
    oi.sales,
    oi.quantity,
    oi.discount,
    oi.profit,
    oi.shipping_cost
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories cat
    ON p.category_id = cat.category_id
JOIN locations l
    ON o.location_id = l.location_id
LIMIT 20;