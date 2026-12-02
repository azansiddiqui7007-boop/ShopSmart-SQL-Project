-- ============================================================
-- ShopSmart Online Store | 51 SQL practice tasks (PostgreSQL)
-- Levels: 1 Beginner | 2 Aggregation | 3 Joins | 4 Intermediate
--         5 Window functions | 6 Views, DML, Indexes
-- Revenue = quantity * unit_price * (1 - discount_pct/100.0),
-- counted only for order_status = 'Delivered' unless stated.
-- ============================================================

--########## Level 1: Beginner (SELECT, WHERE, ORDER BY, LIMIT) ##########
--Task 1.	Show all rows from customers.
Select * From customers;

--Task 2.	Show only first_name, last_name and city of all customers.
Select 
	first_name,
	last_name,
	city
From customers;

--Task 3.	List the distinct cities where customers live, in alphabetical order.
Select distinct(city)
From customers
order by 1
Asc;

--Task 4.	Find all customers from Jhansi.
Select * From customers
Where city = 'Jhansi';

--Task 5.	List products with unit_price above 1000 (name and price), most expensive first.
Select product_name, unit_price
From products
Where unit_price > 1000
Order By unit_price
Desc;

--Task 6.	Show the 5 most expensive products.
Select * From products
Order By unit_price
Desc
Limit 5;

--Task 7.	Find customers whose first name starts with “A” (case-insensitive).
--Hint: Use ILIKE for case insensitivity
Select * From customers
Where first_name Ilike 'a%';

--Task 8.	List products in the Electronics or Sports category.
Select * From products
Where category In('Electronics', 'Sports');

--Task 9.	List orders placed between 2025-01-01 and 2026-03-31.
Select * From orders
Where order_date
Between '2025-01-01' And '2026-03-31'
Order By order_date;

--Task 10.	Find customers who have no phone number recorded.
Select *
From customers
Where phone is null;

--Task 11.	How many orders are not linked to any campaign (organic orders)?
Select Count(*) as organic_orders
From orders
Where campaign_id is null;

--task 12.	For every product show name, price, cost, profit_per_unit and margin_pct (rounded), highest profit first.
Select product_name,
		unit_price,
		cost_price,
		Round(unit_price - cost_price, 2) as profit_per_unit,
		Round(((unit_price - cost_price) / unit_price) * 100, 1) as margin_pct
From products
Order By profit_per_unit
Desc;

--########## Level 2: Aggregation (COUNT, SUM, AVG, GROUP BY, HAVING) ##########
--Task 13.	How many customers are there, and how many have a phone number? (Notice COUNT(*) vs COUNT(column).)
Select 
	Count(*) as total_customers,
	Count(phone) as CustomersWithPhone
From customers;

--Task 14.	Find the cheapest, costliest and average product price.
Select
	Min(unit_price) as cheapest_product,
	Max(unit_price) as costliest_product,
	Round(avg(unit_price), 2) as avg_product_price
From products;

--Task 15.	Number of customers per state, highest first.
Select
	Distinct(state),
	Count(*) as total_customers
From customers
Group By state
Order By Count(*)
Desc;

--Task 16.	Number of orders per order_status.
Select
	Distinct(order_status),
	Count(*)
From orders
Group By 1
Order By 2;

--Task 17.	Average unit_price per category (2 decimals).
Select 
	Distinct(category),
	Round(avg(unit_price), 2) as avg_unit_price
From products
Group By category;

--Task 18.	Categories that have more than 6 products.
Select 
	Distinct(category),
	Count(*) as total_products
From products
Group By category
Having Count(*) > 6;

--Task 19.	Number of orders per payment_method.
Select
	Distinct(payment_method),
	Count(*) as total_orders
From orders
Group By payment_method;

--Task 20.	Number of campaigns and total budget per marketing channel.
Select 
	Distinct(channel),
	Count(*) as total_campaigns,
	Sum(budget) as total_budget
From marketing_campaigns
Group By channel;

--##########Level 3: Joins##########
--Task 21.	Show order_id, order_date and the customer’s full name for the first 20 orders by date.
Select 
	o.order_id,
	o.order_date,
	c.first_name || ' ' || c.last_name as customer_name
From orders o 
Join customers c
on o.customer_id = c.customer_id
Order By order_date
Limit 20;

--Task 22.	Show each order item with its product name and category (first 20 rows).
Select
	i.order_item_id,
	p.product_name,
	p.category
From order_items i
Join products p
On i.product_id = p.product_id
Order By order_item_id
Limit 20;

--Task 23.	Find customers who have never placed an order.
Select
	c.customer_id,
	c.first_name || ' ' || c.last_name as customer_name
From customers c
Left Join orders o
On o.customer_id = c.customer_id
Where order_id is null
Order By customer_id;

--task 24.	Revenue per product category.
Select
	p.category,
	Round(Sum(i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)), 2) as revenue
From products p
Join order_items i On p.product_id = i.product_id
Join orders o On o.order_id = i.order_id
Where o.order_status = 'Delivered'
Group By p.category
Order By revenue Desc;

--Task 25.	Number of orders and revenue per customer city.
SELECT
	c.city,
	COUNT(DISTINCT o.order_id) AS orders,
	ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)), 2) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'Delivered'
GROUP BY city
ORDER BY revenue DESC;

--Task 26.	List orders with their campaign name; show “Organic” when there is no campaign (first 30 rows).
SELECT
	o.order_id,
	o.order_date,
	COALESCE(m.campaign_name, 'Organic') AS campaign
FROM orders o LEFT JOIN marketing_campaigns m
ON m.campaign_id = o.campaign_id
LIMIT 30;

--Task 27.	Campaign performance: orders, revenue, budget and revenue per rupee spent, best campaign first.
SELECT
	m.campaign_name,
	COUNT(DISTINCT(o.order_id)) AS total_orders,
	ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)), 2) AS revenue,
	m.budget,
	ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)) / m.budget, 2) AS revenue_per_rupee
FROM marketing_campaigns m
JOIN orders o ON m.campaign_id = o.campaign_id
JOIN order_items i ON o.order_id = i.order_id
WHERE order_status = 'Delivered'
GROUP BY m.campaign_name, m.budget
ORDER BY revenue_per_rupee
DESC;
	
--Task 28.	Top 10 customers by revenue (full name, city, revenue).
SELECT
	c.first_name || ' ' || c.last_name AS customer_name,
	c.city,
	ROUND(SUM(i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)), 2) AS revenue
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
JOIN order_items i
ON o.order_id = i.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, customer_name, c.city
ORDER BY revenue DESC
LIMIT 10;

--Task 29.	Customers acquired via Instagram who placed at least 8 orders.
SELECT
	c.customer_id,
	c.first_name || ' ' || last_name AS customer_name,
	COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.acquisition_channel = 'Instagram'
GROUP BY c.customer_id,
		 customer_name
HAVING COUNT(o.order_id) >= 8
ORDER BY total_orders;

--########## Level 4: Intermediate (subqueries, CASE, CTEs, dates) ##########
--Task 30.	Products priced above the average product price.
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

--Task 31.	Customers who have at least one Cancelled order (use EXISTS).
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
WHERE EXISTS(
			SELECT 1 FROM orders o
			WHERE c.customer_id = o.customer_id
			AND o.order_status = 'Cancelled')
ORDER BY customer_id;

--Task 32.	Customers whose number of orders is above the average orders per customer.
SELECT c.customer_id, c.first_name, c.last_name, COUNT(o.order_id) AS total_orders
FROM customers c JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > (SELECT COUNT(DISTINCT order_id) * 1.0 / COUNT(DISTINCT customer_id) FROM orders)
ORDER BY total_orders desc;
	
--Task 33.	Classify products as Budget (< 500), Mid (500 to 1999) or Premium (2000+) and count products per tier.
SELECT CASE
		WHEN unit_price < 500 THEN 'Budget'
		WHEN unit_price < 2000 THEN 'Mid'
		ELSE 'Premium'
		END AS price_tier,
		COUNT(*) AS total_products
FROM products
GROUP BY 1
ORDER BY total_products DESC;
--Task 34.	Segment customers by revenue: Gold (50000+), Silver (25000 to 49999), Bronze (below 25000), then count customers per segment. Use a CTE.
With customer_revenue AS(
	SELECT o.customer_id,
	SUM (i.quantity * i.unit_price * (1 - discount_pct / 100.0)) AS revenue
	FROM orders o JOIN order_items i
	ON o.order_id = i.order_id
	WHERE o.order_status = 'Delivered'
	GROUP BY o.customer_id
	)
SELECT CASE
	WHEN revenue >= 50000 THEN 'Gold'
	WHEN revenue >= 25000 THEN 'Silver'
	ELSE 'Bronze'
	END AS customer_segment,
	COUNT(*) AS customers
FROM customer_revenue
GROUP BY 1
ORDER BY customers DESC;

--Task 35.	Monthly orders and revenue for 2025.
SELECT 
	TO_CHAR(o.order_date, 'YYYY-MM') AS order_month,
	COUNT(DISTINCT o.order_id) as orders,
	ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS revenue
FROM orders o JOIN order_items i
ON o.order_id = i.order_id
WHERE o.order_status = 'Delivered'
AND o.order_date >= '2025-01-01' AND o.order_date <= '2025-12-31'
GROUP BY 1
ORDER BY 1;
--Task 36.	Number of orders by day of the week (Monday to Sunday).
SELECT 
	EXTRACT(ISODOW FROM order_date) AS day_number,
	TRIM(TO_CHAR(order_date, 'Day')) AS day_name,
	COUNT(*) AS orders
FROM orders
GROUP BY 1, 2
ORDER BY 1;

--Task 37.	For each customer, how many days passed between signup and first order? Show the 10 longest gaps.
SELECT 
	c.customer_id,
	c.signup_date,
	MIN(o.order_date) AS first_order_date,
	MIN(o.order_date) - c.signup_date AS days_to_first_order
FROM customers c JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY 1, 2
ORDER BY 4 DESC
LIMIT 10;

--Task 38.	For each payment method, find the percentage of orders that were Cancelled or Returned.
SELECT
	payment_method,
	COUNT(*) AS orders,
	COUNT(*) FILTER (WHERE order_status IN ('Cancelled', 'Returned')) AS undelivered,
	ROUND(100.0 * COUNT(*) FILTER (WHERE order_status IN ('Cancelled', 'Returned')) / COUNT(*), 2) AS pct_undelivered
FROM orders
GROUP BY payment_method
ORDER BY 4 DESC;
	
--Task 39.	Average order value per quarter in 2025 (build order totals in a CTE first).
WITH order_totals AS(
	SELECT o.order_id,
		   o.order_date,
		   SUM (i.quantity * i.unit_price * (1 - discount_pct / 100.0)) AS order_value
	FROM orders o JOIN order_items i
	ON o.order_id = i.order_id
	WHERE o.order_status = 'Delivered'
	  AND o.order_date BETWEEN '2025-01-01' AND '2025-12-31'
	GROUP BY 1, 2
)
SELECT EXTRACT (QUARTER FROM order_date) as quarter,
	COUNT(*) AS orders,
	ROUND(AVG (order_value), 2) AS avg_order_value
FROM order_totals
GROUP BY 1
ORDER BY 1;

--########## LEVEL 5: Window functions and analytics ##########
--Task 40.	Top 3 products by revenue within each category (RANK()).
WITH product_revenue AS(
	SELECT p.product_id, p.product_name, p.category,
	SUM(i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)) AS revenue
	FROM order_items i
	JOIN orders o ON i.order_id = o.order_id
	JOIN products p ON p.product_id = i.product_id
	WHERE order_status = 'Delivered'
	GROUP BY p.product_id, p.product_name, p.category
),
ranked AS (
		SELECT *,
				RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS rnk
				FROM product_revenue
)
SELECT
		product_name, category, ROUND(revenue, 2) AS revenue, rnk
		FROM ranked
		WHERE rnk <= 3
		ORDER BY category, rnk;

--Task 41.	Monthly revenue for 2026 with a running total.
WITH monthly AS(
	SELECT 
		TO_CHAR (o.order_date, 'YYYY-MM') AS order_month,
		SUM (i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)) AS revenue
		FROM orders o
		JOIN order_items i ON o.order_id = i.order_id
		WHERE o.order_date > '2025-12-31'
		AND o.order_status = 'Delivered'
		GROUP BY 1)
SELECT
	order_month, revenue,
	SUM (revenue) OVER (ORDER BY order_month) AS running_revenue
FROM monthly
ORDER BY order_month;

--Task 42.	Month-over-month revenue growth % across all months (LAG()).
WITH monthly AS(
	SELECT
		TO_CHAR (o.order_date, 'YYYY-MM') AS order_month,
		SUM (i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)) AS revenue
		FROM orders o
		JOIN order_items i ON o.order_id = i.order_id
		WHERE order_status = 'Delivered'
		GROUP BY 1
)
SELECT order_month,
		ROUND(revenue, 2) as revenue,
		ROUND(LAG (revenue) OVER (ORDER BY order_month), 2) AS prev_month_rev,
		ROUND(100 * (revenue - LAG (revenue) OVER (ORDER BY order_month))
		/ NULLIF (LAG (revenue) OVER (ORDER BY order_month), 0), 2) AS mom_growth_pct
FROM monthly
ORDER BY order_month;

--Task 43.	For each customer, number their orders (1st, 2nd, …) and show days since their previous order.
SELECT
	customer_id,
	order_id,
	order_date,
	ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS order_number,
	order_date - LAG (order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS days_since_prev_order
FROM orders
ORDER BY customer_id, order_number;

--Task 44.	Each customer’s most recent order (ROW_NUMBER()).
WITH recent AS (
		SELECT
			customer_id, order_id, order_date, order_status,
			ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS recent_order
			FROM orders
)
SELECT
	customer_id,
	order_id,
	order_date,
	order_status
FROM recent
WHERE recent_order = 1
ORDER BY customer_id;

--Task 45.	Each category’s share of total revenue (%).
WITH cat_rev AS (
	SELECT p.category,
	SUM (i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)) AS revenue
	FROM order_items i
	JOIN orders o ON o.order_id = i.order_id
	JOIN products p ON p.product_id = i.product_id
	WHERE o.order_status = 'Delivered'
	GROUP BY category
)
SELECT
	category, revenue,
	ROUND(100 * revenue / SUM(revenue) OVER (), 2) AS pct_of_total
FROM cat_rev
ORDER BY revenue DESC;

--Task 46.	Repeat purchase rate: what % of buyers placed 2 or more orders?
WITH order_count AS (
	SELECT
		customer_id, COUNT (*) AS n_orders
	FROM orders
	GROUP BY customer_id
)
SELECT
	COUNT (*) AS buyers,
	COUNT (*) FILTER (WHERE n_orders >= 2) AS repeat_buyers,
	ROUND(100.0 * COUNT (*) FILTER (WHERE n_orders >= 2) / COUNT (*), 2) AS repeat_rate_pct
FROM order_count;

--Task 47.	Average revenue per customer by acquisition channel. Include customers with no delivered orders as 0.
WITH customer_revenue AS (
	SELECT
		c.customer_id, c.acquisition_channel,
		COALESCE (SUM (i.quantity * i.unit_price * (1 - discount_pct / 100.0)), 0) AS revenue
	FROM customers c
	LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.order_status = 'Delivered'
	LEFT JOIN order_items i ON o.order_id = i.order_id
	GROUP BY c.customer_id, c.acquisition_channel
)
SELECT
	acquisition_channel,
	COUNT (*) AS n_customers,
	ROUND(AVG (revenue), 2) AS avg_revenue,
	ROUND (SUM (revenue), 2) AS total_revenue
FROM customer_revenue
GROUP BY acquisition_channel
ORDER BY avg_revenue DESC;

--########## Level 6: Bonus (views, DML, indexes) ##########
--Task 48.	Create a view v_order_value with one row per order and its total value, then query the 10 biggest orders.
CREATE OR REPLACE VIEW v_order_value AS
SELECT
	o.order_id,
	o.customer_id,
	o.order_date,
	o.order_status,
	SUM (i.quantity * i.unit_price * (1 - i.discount_pct / 100.0)) AS order_value
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
GROUP BY 1, 2, 3, 4;

SELECT * FROM v_order_value
ORDER BY order_value DESC
LIMIT 10;

--Task 49.	Inside a transaction, raise Book prices by 10%, check the result, then ROLLBACK.
BEGIN;
UPDATE products
SET unit_price = ROUND(unit_price * 1.10, 2) 
WHERE category = 'Books';

SELECT product_name, unit_price
FROM products
WHERE category = 'Books';
ROLLBACK;
--Task 50.	Inside a transaction, insert a test customer (id 201), check it, then delete it.
BEGIN;
INSERT INTO customers(
			customer_id, first_name, last_name, email, phone, city, state, signup_date, acquisition_channel)
VALUES (201, 'Test', 'User', 'test.user@example.com', '9659452153', 'Patna', 'Bihar', '2026-11-21', 'Instagram');

SELECT * FROM customers WHERE customer_id = 201;

DELETE FROM customers 
WHERE customer_id = 201;
COMMIT;
--Task51.	Run EXPLAIN ANALYZE on SELECT * FROM orders WHERE customer_id = 42, create an index on orders(customer_id), and compare the plans.
EXPLAIN ANALYZE SELECT * FROM orders WHERE customer_id = 42;

DROP INDEX IF EXISTS idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

EXPLAIN ANALYZE SELECT * FROM orders WHERE customer_id = 42;
