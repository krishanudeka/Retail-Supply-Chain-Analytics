-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 08_business_analysis_queries.sql
-- Purpose: Business analysis queries for retail sales performance
-- ============================================================

USE retail_sales_analytics;

-- ============================================================
-- 1. Overall business KPIs
-- ============================================================

SELECT
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(SUM(oi.sales) / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id;

-- ============================================================
-- 2. Yearly sales and profit trend
-- ============================================================

SELECT
    YEAR(o.order_date) AS order_year,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
GROUP BY YEAR(o.order_date)
ORDER BY order_year;

-- ============================================================
-- 3. Sales and profit by category
-- ============================================================

SELECT
    cat.category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories cat
    ON p.category_id = cat.category_id
GROUP BY cat.category
ORDER BY total_sales DESC;

-- ============================================================
-- 4. Sales and profit by sub-category
-- ============================================================

SELECT
    cat.category,
    cat.sub_category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories cat
    ON p.category_id = cat.category_id
GROUP BY cat.category, cat.sub_category
ORDER BY total_profit DESC;

-- ============================================================
-- 5. Sales and profit by customer segment
-- ============================================================

SELECT
    c.segment,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(DISTINCT o.order_id) AS order_count,
    ROUND(SUM(oi.sales) / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY total_sales DESC;

-- ============================================================
-- 6. Sales and profit by market and region
-- ============================================================

SELECT
    l.market,
    l.region,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    COUNT(DISTINCT o.order_id) AS order_count
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN locations l
    ON o.location_id = l.location_id
GROUP BY l.market, l.region
ORDER BY total_sales DESC;

-- ============================================================
-- 7. Top 10 countries by sales
-- ============================================================

SELECT
    l.country,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    COUNT(DISTINCT o.order_id) AS order_count
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN locations l
    ON o.location_id = l.location_id
GROUP BY l.country
ORDER BY total_sales DESC
LIMIT 10;

-- ============================================================
-- 8. Bottom 10 products by profit
-- ============================================================

SELECT
    p.product_name,
    cat.category,
    cat.sub_category,
    ROUND(SUM(oi.sales), 2) AS total_sales,
    ROUND(SUM(oi.profit), 2) AS total_profit,
    ROUND(SUM(oi.profit) / NULLIF(SUM(oi.sales), 0) * 100, 2) AS profit_margin_pct,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories cat
    ON p.category_id = cat.category_id
GROUP BY p.product_name, cat.category, cat.sub_category
ORDER BY total_profit ASC
LIMIT 10;

-- ============================================================
-- 9. High-discount, negative-profit order lines
-- ============================================================

SELECT
    oi.row_id,
    o.order_id,
    o.order_date,
    c.customer_name,
    c.segment,
    p.product_name,
    cat.category,
    cat.sub_category,
    l.country,
    oi.sales,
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
WHERE oi.discount > 0.20
  AND oi.profit < 0
ORDER BY oi.profit ASC
LIMIT 20;