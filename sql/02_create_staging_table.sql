-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 02_create_staging_table.sql
-- Purpose: Create a staging table for the raw Global Superstore dataset
-- ============================================================

USE retail_sales_analytics;

DROP TABLE IF EXISTS stg_global_superstore;

CREATE TABLE stg_global_superstore (
    category          VARCHAR(100),
    city              VARCHAR(100),
    country           VARCHAR(100),
    customer_id       VARCHAR(50),
    customer_name     VARCHAR(150),
    discount          DECIMAL(10,4),
    market            VARCHAR(50),
    record_count      INT,
    order_date_raw    VARCHAR(50),
    order_id          VARCHAR(50),
    order_priority    VARCHAR(50),
    product_id        VARCHAR(50),
    product_name      VARCHAR(255),
    profit            DECIMAL(12,4),
    quantity          INT,
    region            VARCHAR(50),
    row_id            INT,
    sales             DECIMAL(12,4),
    segment           VARCHAR(50),
    ship_date_raw     VARCHAR(50),
    ship_mode         VARCHAR(50),
    shipping_cost     DECIMAL(12,4),
    state             VARCHAR(100),
    sub_category      VARCHAR(100),
    order_year        INT,
    market2           VARCHAR(100),
    week_num          INT
);