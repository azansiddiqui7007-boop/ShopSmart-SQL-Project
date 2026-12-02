# 🛒 ShopSmart: E-Commerce SQL Analysis (PostgreSQL)

A hands-on SQL project built around **ShopSmart**, a fictional Indian online store. It uses a 5-table relational database and **51 progressively harder tasks**, from basic `SELECT` to joins, CTEs, window functions, views, transactions and indexing.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-51%20tasks-orange)

## 📊 Dataset

| Table | Rows | Description |
|---|---:|---|
| `customers` | 200 | Customer profile, city/state, signup date, acquisition channel |
| `products` | 39 | Product catalogue with category, brand, price and cost |
| `marketing_campaigns` | 12 | Campaigns with channel, dates and budget (INR) |
| `orders` | 1,000 | Orders with status, payment method and campaign (NULL = organic) |
| `order_items` | 2,563 | Line items with quantity, unit price and discount % |

### Relationships

```
customers (customer_id) ──< orders (customer_id)
marketing_campaigns (campaign_id) ──< orders (campaign_id)   -- NULL = organic order
orders (order_id) ──< order_items (order_id)
products (product_id) ──< order_items (product_id)
```

**Revenue formula:** `quantity * unit_price * (1 - discount_pct / 100.0)`, counted only for `order_status = 'Delivered'` unless a task says otherwise.

## 🧠 Skills Demonstrated

| Level | Topics | Tasks |
|---|---|---|
| 1. Beginner | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `ILIKE`, `BETWEEN`, `IN`, `IS NULL` | 1–12 |
| 2. Aggregation | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING` | 13–20 |
| 3. Joins | `INNER`/`LEFT JOIN`, multi-table joins, `COALESCE` | 21–29 |
| 4. Intermediate | Subqueries, `EXISTS`, `CASE`, CTEs, date functions, `FILTER` | 30–39 |
| 5. Window functions | `RANK`, `ROW_NUMBER`, `LAG`, running totals, `SUM() OVER ()` | 40–47 |
| 6. Bonus | Views, transactions (`BEGIN`/`ROLLBACK`), `EXPLAIN ANALYZE`, indexes | 48–51 |

## 🔍 Key Findings

- **Revenue:** Delivered orders (781 of 1,000) generated about **₹51.6 lakh**.
- **Top categories:** Electronics leads with ~31% of revenue, followed by Home & Kitchen (~24%) and Fashion (~20%).
- **Best campaign ROI:** *Back to College* returns ₹2.37 revenue per rupee spent, ahead of *Year End Clearance* (₹2.09) and *Monsoon Deals* (₹1.85).
- **Order leakage:** About 15% of orders are Cancelled or Returned. Cash on Delivery has the highest rate at ~19.4%.
- **Organic share:** 700 of 1,000 orders (70%) are not tied to any campaign.
- **Retention:** About 98% of buyers placed 2 or more orders (the data is synthetic, so this is unusually high).

## 📁 Repository Structure

```
shopsmart-sql-project/
├── README.md
├── data/                      # Source CSV files
│   ├── customers.csv
│   ├── products.csv
│   ├── marketing_campaigns.csv
│   ├── orders.csv
│   └── order_items.csv
├── sql/
│   ├── 01_schema.sql          # Drops and creates all tables
│   ├── 02_load_data.sql       # Loads CSVs with \copy and checks row counts
│   └── 03_analysis_queries.sql  # All 51 tasks with solutions
└── docs/
    └── SQL_Practice_Tasks.docx  # Original task list
```

## 🚀 How to Run

```bash
# 1. Create a database
createdb -U postgres shopsmart

# 2. From the repository root:
psql -U postgres -d shopsmart -f sql/01_schema.sql
psql -U postgres -d shopsmart -f sql/02_load_data.sql
psql -U postgres -d shopsmart -f sql/03_analysis_queries.sql
```

**pgAdmin users:** run `01_schema.sql`, then import each CSV into its table (Header = Yes), then run `03_analysis_queries.sql`.

All three scripts can be re-run safely and were tested end to end on PostgreSQL 16.

## 📝 Notes

- Order dates in the dataset span Nov 2025 to Aug 2028 (synthetic data), so some orders are dated in the future.
- `Task 49` and `Task 50` run inside transactions, so they leave the data unchanged.

## 👤 Author

**<Your Name>**: [LinkedIn](https://linkedin.com/in/your-profile) · [GitHub](https://github.com/your-username)
