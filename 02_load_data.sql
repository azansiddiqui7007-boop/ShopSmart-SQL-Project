-- ============================================================
-- Load CSV data. Run from the REPOSITORY ROOT with psql, e.g.:
--   psql -U postgres -d shopsmart -f sql/02_load_data.sql
-- (\copy reads files client-side, so relative paths work.)
-- pgAdmin users: right-click each table > Import/Export, Header = Yes.
-- ============================================================

\copy customers(customer_id, first_name, last_name, email, phone, city, state, signup_date, acquisition_channel) FROM 'data/customers.csv' CSV HEADER
\copy products(product_id, product_name, category, brand, unit_price, cost_price, stock_quantity) FROM 'data/products.csv' CSV HEADER
\copy marketing_campaigns(campaign_id, campaign_name, channel, start_date, end_date, budget) FROM 'data/marketing_campaigns.csv' CSV HEADER
\copy orders(order_id, customer_id, order_date, order_status, payment_method, campaign_id) FROM 'data/orders.csv' CSV HEADER
\copy order_items(order_item_id, order_id, product_id, quantity, unit_price, discount_pct) FROM 'data/order_items.csv' CSV HEADER

-- Sanity check (expected: 200 | 39 | 12 | 1000 | 2563)
SELECT (SELECT COUNT(*) FROM customers)           AS customers,
       (SELECT COUNT(*) FROM products)            AS products,
       (SELECT COUNT(*) FROM marketing_campaigns) AS campaigns,
       (SELECT COUNT(*) FROM orders)              AS orders,
       (SELECT COUNT(*) FROM order_items)         AS order_items;
