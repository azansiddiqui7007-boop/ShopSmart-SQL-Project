-- ============================================================
-- ShopSmart Online Store | PostgreSQL schema
-- Run order: 01_schema.sql -> 02_load_data.sql -> 03_analysis_queries.sql
-- ============================================================

DROP VIEW  IF EXISTS v_order_value;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS marketing_campaigns;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id         INT PRIMARY KEY,
    first_name          VARCHAR(20),
    last_name           VARCHAR(20),
    email               VARCHAR(50),
    phone               VARCHAR(15),
    city                VARCHAR(20),
    state               VARCHAR(30),
    signup_date         DATE,
    acquisition_channel VARCHAR(30)
);

CREATE TABLE products (
    product_id     INT PRIMARY KEY,
    product_name   VARCHAR(50),
    category       VARCHAR(30),
    brand          VARCHAR(20),
    unit_price     NUMERIC(10,2),
    cost_price     NUMERIC(10,2),
    stock_quantity INT
);

CREATE TABLE marketing_campaigns (
    campaign_id   INT PRIMARY KEY,
    campaign_name VARCHAR(50),
    channel       VARCHAR(20),
    start_date    DATE,
    end_date      DATE,
    budget        INT          -- budget in INR (budget_inr in the CSV)
);

CREATE TABLE orders (
    order_id       INT PRIMARY KEY,
    customer_id    INT REFERENCES customers(customer_id),
    order_date     DATE,
    order_status   VARCHAR(15),
    payment_method VARCHAR(25),
    campaign_id    INT REFERENCES marketing_campaigns(campaign_id)  -- NULL = organic order
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id      INT REFERENCES orders(order_id),
    product_id    INT REFERENCES products(product_id),
    quantity      INT,
    unit_price    INT,
    discount_pct  INT
);
