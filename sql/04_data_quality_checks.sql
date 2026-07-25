-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 04_data_quality_checks.sql
-- Purpose: Validate imported staging data before normalization
-- ============================================================

USE retail_sales_analytics;

-- 1. Total number of rows
SELECT COUNT(*) AS total_rows
FROM stg_global_superstore;

-- 2. Check missing values in key ID columns
SELECT
    SUM(CASE WHEN row_id IS NULL THEN 1 ELSE 0 END) AS missing_row_id,
    SUM(CASE WHEN order_id IS NULL OR order_id = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN customer_id IS NULL OR customer_id = '' THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN product_id IS NULL OR product_id = '' THEN 1 ELSE 0 END) AS missing_product_id
FROM stg_global_superstore;

-- 3. Check whether row_id is unique
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS distinct_row_ids,
    COUNT(*) - COUNT(DISTINCT row_id) AS duplicate_row_ids
FROM stg_global_superstore;

-- 4. Count distinct business entities
SELECT
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(DISTINCT customer_id) AS distinct_customers,
    COUNT(DISTINCT product_id) AS distinct_products,
    COUNT(DISTINCT country) AS distinct_countries,
    COUNT(DISTINCT category) AS distinct_categories,
    COUNT(DISTINCT sub_category) AS distinct_sub_categories
FROM stg_global_superstore;

-- 5. Check date fields as raw text
SELECT
    MIN(order_date_raw) AS min_order_date_raw,
    MAX(order_date_raw) AS max_order_date_raw,
    MIN(ship_date_raw) AS min_ship_date_raw,
    MAX(ship_date_raw) AS max_ship_date_raw
FROM stg_global_superstore;

-- 6. Check numeric ranges
SELECT
    MIN(sales) AS min_sales,
    MAX(sales) AS max_sales,
    AVG(sales) AS avg_sales,
    MIN(profit) AS min_profit,
    MAX(profit) AS max_profit,
    AVG(profit) AS avg_profit,
    MIN(shipping_cost) AS min_shipping_cost,
    MAX(shipping_cost) AS max_shipping_cost,
    AVG(shipping_cost) AS avg_shipping_cost
FROM stg_global_superstore;

-- 7. Check suspicious negative or zero values
SELECT
    SUM(CASE WHEN sales < 0 THEN 1 ELSE 0 END) AS negative_sales_rows,
    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END) AS zero_or_negative_quantity_rows,
    SUM(CASE WHEN shipping_cost < 0 THEN 1 ELSE 0 END) AS negative_shipping_cost_rows,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS negative_profit_rows
FROM stg_global_superstore;

-- 8. Preview imported data
SELECT *
FROM stg_global_superstore
LIMIT 10;

