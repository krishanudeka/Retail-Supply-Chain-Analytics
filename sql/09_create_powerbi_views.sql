-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 09_create_powerbi_views.sql
-- Purpose: Create business-ready SQL views for Power BI reporting
-- ============================================================

USE retail_sales_analytics;

-- ============================================================
-- 1. Main sales fact view
-- One row per order line with joined business dimensions
-- ============================================================

CREATE OR REPLACE VIEW vw_sales_fact AS
SELECT
    oi.row_id,
    o.order_id,
    o.order_date,
    o.ship_date,
    DATEDIFF(o.ship_date, o.order_date) AS shipping_days,

    c.customer_id,
    c.customer_name,
    c.segment,

    p.product_id,
    p.product_name,
    cat.category,
    cat.sub_category,

    l.location_id,
    l.city,
    l.state,
    l.country,
    l.region,
    l.market,
    l.market2,

    o.ship_mode,
    o.order_priority,

    oi.sales,
    oi.quantity,
    oi.discount,
    oi.profit,
    oi.shipping_cost,

    ROUND(oi.profit / NULLIF(oi.sales, 0) * 100, 2) AS line_profit_margin_pct,

    YEAR(o.order_date) AS order_year,
    QUARTER(o.order_date) AS order_quarter,
    MONTH(o.order_date) AS order_month,
    MONTHNAME(o.order_date) AS order_month_name,
    WEEK(o.order_date) AS order_week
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
    ON o.location_id = l.location_id;

-- ============================================================
-- 2. Date dimension view
-- One row per order date
-- Useful for Power BI time relationships
-- ============================================================

CREATE OR REPLACE VIEW vw_date_dim AS
SELECT DISTINCT
    o.order_date AS date_value,
    YEAR(o.order_date) AS year,
    QUARTER(o.order_date) AS quarter,
    MONTH(o.order_date) AS month_number,
    MONTHNAME(o.order_date) AS month_name,
    WEEK(o.order_date) AS week_number,
    DAY(o.order_date) AS day_of_month,
    DAYNAME(o.order_date) AS day_name
FROM orders o
WHERE o.order_date IS NOT NULL;

-- ============================================================
-- 3. Product performance view
-- Aggregated product/category performance
-- ============================================================

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_name,
    cat.category,
    cat.sub_category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold,
    COUNT(DISTINCT oi.order_id) AS order_count,
    ROUND(AVG(oi.discount), 4) AS avg_discount,
    ROUND(SUM(oi.shipping_cost), 2) AS total_shipping_cost
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories cat
    ON p.category_id = cat.category_id
GROUP BY
    p.product_id,
    p.product_name,
    cat.category,
    cat.sub_category;

-- ============================================================
-- 4. Customer performance view
-- Aggregated customer and segment behavior
-- ============================================================

CREATE OR REPLACE VIEW vw_customer_performance AS
SELECT
    c.customer_id,
    c.customer_name,
    c.segment,
    COUNT(DISTINCT o.order_id) AS order_count,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.sales) / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS last_order_date
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.segment;

-- ============================================================
-- 5. Market performance view
-- Aggregated geography/market performance
-- ============================================================

CREATE OR REPLACE VIEW vw_market_performance AS
SELECT
    l.market,
    l.market2,
    l.region,
    l.country,
    l.state,
    l.city,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT o.customer_id) AS customer_count,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.sales) / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN locations l
    ON o.location_id = l.location_id
GROUP BY
    l.market,
    l.market2,
    l.region,
    l.country,
    l.state,
    l.city;

-- ============================================================
-- 6. Monthly sales view
-- Aggregated monthly trend for Power BI line charts
-- ============================================================

DROP VIEW IF EXISTS vw_monthly_sales;

CREATE VIEW vw_monthly_sales AS
SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    CONCAT(YEAR(o.order_date), '-', LPAD(MONTH(o.order_date), 2, '0')) AS year_month_label,
    MIN(o.order_date) AS month_start_date,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT o.customer_id) AS customer_count,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.sales) / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date),
    CONCAT(YEAR(o.order_date), '-', LPAD(MONTH(o.order_date), 2, '0'));