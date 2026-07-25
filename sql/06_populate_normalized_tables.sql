-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 06_populate_normalized_tables.sql
-- Purpose: Populate normalized relational tables from staging data
-- ============================================================

USE retail_sales_analytics;

-- ============================================================
-- Optional safety step: clear final tables before reloading
-- Child tables must be cleared before parent tables
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE order_items;
TRUNCATE TABLE orders;
TRUNCATE TABLE products;
TRUNCATE TABLE categories;
TRUNCATE TABLE customers;
TRUNCATE TABLE locations;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 1. Populate customers
-- One row per unique customer
-- ============================================================

INSERT INTO customers (
    customer_id,
    customer_name,
    segment
)
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM stg_global_superstore
WHERE customer_id IS NOT NULL
  AND customer_id <> '';

-- ============================================================
-- 2. Populate categories
-- One row per unique category/sub-category combination
-- ============================================================

INSERT INTO categories (
    category,
    sub_category
)
SELECT DISTINCT
    category,
    sub_category
FROM stg_global_superstore
WHERE category IS NOT NULL
  AND sub_category IS NOT NULL;

-- ============================================================
-- 3. Populate products
-- Each product_id should appear once in the product dimension.
-- Some product_ids have multiple product_name text variations.
-- For this project, MIN(product_name) is used as a stable representative name.
-- ============================================================

INSERT INTO products (
    product_id,
    product_name,
    category_id
)
SELECT
    product_clean.product_id,
    product_clean.product_name,
    c.category_id
FROM (
    SELECT
        product_id,
        MIN(product_name) AS product_name,
        MIN(category) AS category,
        MIN(sub_category) AS sub_category
    FROM stg_global_superstore
    WHERE product_id IS NOT NULL
      AND product_id <> ''
    GROUP BY product_id
) AS product_clean
JOIN categories c
    ON product_clean.category = c.category
   AND product_clean.sub_category = c.sub_category;

-- ============================================================
-- 4. Populate locations
-- One row per unique geographic combination
-- ============================================================

INSERT INTO locations (
    city,
    state,
    country,
    region,
    market,
    market2
)
SELECT DISTINCT
    city,
    state,
    country,
    region,
    market,
    market2
FROM stg_global_superstore;

-- ============================================================
-- 5. Populate orders
-- One row per unique order_id
-- We select one real representative row per order using MIN(row_id).
-- This avoids creating artificial location combinations with MIN(city), MIN(state), etc.
-- The <=> operator is MySQL's NULL-safe equality operator.
-- ============================================================

INSERT INTO orders (
    order_id,
    order_date,
    ship_date,
    ship_mode,
    order_priority,
    customer_id,
    location_id
)
SELECT
    s.order_id,
    STR_TO_DATE(s.order_date_raw, '%c/%e/%Y') AS order_date,
    STR_TO_DATE(s.ship_date_raw, '%c/%e/%Y') AS ship_date,
    s.ship_mode,
    s.order_priority,
    s.customer_id,
    l.location_id
FROM stg_global_superstore s
JOIN (
    SELECT
        order_id,
        MIN(row_id) AS representative_row_id
    FROM stg_global_superstore
    WHERE order_id IS NOT NULL
      AND order_id <> ''
    GROUP BY order_id
) AS order_rep
    ON s.order_id = order_rep.order_id
   AND s.row_id = order_rep.representative_row_id
JOIN locations l
    ON s.city <=> l.city
   AND s.state <=> l.state
   AND s.country <=> l.country
   AND s.region <=> l.region
   AND s.market <=> l.market
   AND s.market2 <=> l.market2;
-- ============================================================
-- 6. Populate order_items
-- One row per order line
-- ============================================================

INSERT INTO order_items (
    row_id,
    order_id,
    product_id,
    sales,
    quantity,
    discount,
    profit,
    shipping_cost
)
SELECT
    row_id,
    order_id,
    product_id,
    sales,
    quantity,
    discount,
    profit,
    shipping_cost
FROM stg_global_superstore
WHERE row_id IS NOT NULL;