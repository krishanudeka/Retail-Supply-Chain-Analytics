-- ============================================================
-- Project: End-to-End Retail Sales Analytics Using SQL and Power BI
-- Author: Mahdi Dadgar
-- Script: 05_create_normalized_tables.sql
-- Purpose: Create normalized relational tables from the staging dataset
-- ============================================================

USE retail_sales_analytics;

-- Drop child tables first to avoid foreign key conflicts
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS locations;

-- ============================================================
-- 1. Customers dimension
-- ============================================================

CREATE TABLE customers (
    customer_id     VARCHAR(50) PRIMARY KEY,
    customer_name   VARCHAR(150) NOT NULL,
    segment         VARCHAR(50)
);

-- ============================================================
-- 2. Categories dimension
-- Surrogate key because category + sub_category is descriptive
-- ============================================================

CREATE TABLE categories (
    category_id     INT AUTO_INCREMENT PRIMARY KEY,
    category        VARCHAR(100) NOT NULL,
    sub_category    VARCHAR(100) NOT NULL,
    CONSTRAINT uq_category_subcategory UNIQUE (category, sub_category)
);

-- ============================================================
-- 3. Products dimension
-- ============================================================

CREATE TABLE products (
    product_id      VARCHAR(50) PRIMARY KEY,
    product_name    VARCHAR(255) NOT NULL,
    category_id     INT NOT NULL,
    CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

-- ============================================================
-- 4. Locations dimension
-- Surrogate key because location is defined by multiple fields
-- ============================================================

CREATE TABLE locations (
    location_id     INT AUTO_INCREMENT PRIMARY KEY,
    city            VARCHAR(100),
    state           VARCHAR(100),
    country         VARCHAR(100),
    region          VARCHAR(50),
    market          VARCHAR(50),
    market2         VARCHAR(100),
    CONSTRAINT uq_location UNIQUE (city, state, country, region, market, market2)
);

-- ============================================================
-- 5. Orders table
-- One row per order
-- ============================================================

CREATE TABLE orders (
    order_id         VARCHAR(50) PRIMARY KEY,
    order_date       DATE NOT NULL,
    ship_date        DATE,
    ship_mode        VARCHAR(50),
    order_priority   VARCHAR(50),
    customer_id      VARCHAR(50) NOT NULL,
    location_id      INT NOT NULL,

    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_locations
        FOREIGN KEY (location_id)
        REFERENCES locations(location_id)
);

-- ============================================================
-- 6. Order items fact table
-- One row per order line / product within an order
-- ============================================================

CREATE TABLE order_items (
    row_id          INT PRIMARY KEY,
    order_id        VARCHAR(50) NOT NULL,
    product_id      VARCHAR(50) NOT NULL,
    sales           DECIMAL(12,4),
    quantity        INT,
    discount        DECIMAL(10,4),
    profit          DECIMAL(12,4),
    shipping_cost   DECIMAL(12,4),

    CONSTRAINT fk_order_items_orders
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);