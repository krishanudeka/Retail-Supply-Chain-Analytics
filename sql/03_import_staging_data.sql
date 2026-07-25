-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 03_import_staging_data.sql
-- Purpose: Import processed Global Superstore CSV into staging table
-- ============================================================

USE retail_sales_analytics;

LOAD DATA LOCAL INFILE 'C:/Users/mdadg/Desktop/End-to-End Retail Sales Analytics Using SQL and Power BI/Data/processed/global_superstore_import.csv'
INTO TABLE stg_global_superstore
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    category,
    city,
    country,
    customer_id,
    customer_name,
    discount,
    market,
    record_count,
    order_date_raw,
    order_id,
    order_priority,
    product_id,
    product_name,
    profit,
    quantity,
    region,
    row_id,
    sales,
    segment,
    ship_date_raw,
    ship_mode,
    shipping_cost,
    state,
    sub_category,
    order_year,
    market2,
    week_num
);