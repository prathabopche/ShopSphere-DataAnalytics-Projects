# ShopSphere – E-commerce Sales & Customer Analytics

## Project overview
ShopSphere is a beginner-friendly end-to-end data analytics portfolio project based on a fictional e-commerce business. The goal is to analyze sales, customers, products, payments and returns using SQL, Python and Power BI.

**All supplied data is synthetic.** It does not represent real customers or a real company.

## Business problem
Management wants a clear view of sales performance, product/category contribution, customer purchasing behaviour, payment preferences and product returns. The business currently needs a consolidated view across separate operational datasets.

## Tools
- SQL: joins, filtering, aggregations, CTEs and business questions.
- Python (Pandas): data loading, quality checks, cleaning, exploratory analysis and export of cleaned data.
- Power BI: data model, DAX measures, interactive report and insights.

## Dataset files
- `customers.csv` – customer details and segments
- `products.csv` – product catalog, category, price and cost
- `orders.csv` – order-level information
- `order_items.csv` – item-level order details
- `payments.csv` – payment method, status and amount
- `returns.csv` – returned orders and reasons
- `DATA_DICTIONARY.md` – columns, grain and relationships
- `starter_queries.sql` – example SQL queries to get started

Currency: INR (₹). Dates: YYYY-MM-DD.

## Suggested workflow

### 1. Python
1. Load all CSV files with Pandas.
2. Inspect shape, data types, missing values, duplicates and key uniqueness.
3. Parse date columns and validate numeric columns.
4. Check referential integrity between IDs across files.
5. Explore order status, category sales, payment methods and return reasons.
6. Export cleaned CSV files for SQL/Power BI if needed.

### 2. SQL
1. Import the CSVs into relational tables.
2. Validate primary and foreign key relationships.
3. Practice INNER/LEFT JOIN, GROUP BY, CASE, subqueries and CTEs.
4. Answer the business questions listed in the BRD.
5. Save useful query outputs for validation against Power BI.

### 3. Power BI
1. Import the cleaned tables.
2. Create relationships using the IDs in the data dictionary.
3. Create a date table and mark it as the date table.
4. Build DAX measures and report pages.
5. Add slicers for date, category, city, order status and sales channel.
6. Validate totals against SQL results and document findings.

## Suggested dashboard pages
1. **Executive Overview:** revenue, orders, average order value, delivered-order rate and monthly trend.
2. **Product Analysis:** category/sub-category sales, top products and discount impact.
3. **Customer Analysis:** customer segments, top customers, city/state contribution and repeat purchasing.
4. **Payments & Returns:** payment-method mix, payment success, return rate and return reasons.

## Business questions to answer
- How do monthly sales and order volumes change over time?
- Which product categories and products contribute the most revenue?
- Which cities and customer segments contribute the most sales?
- What is the average order value?
- Which payment methods are most commonly used?
- What share of orders are cancelled, returned or still processing?
- What are the most common return reasons?
- Does discounting appear to be associated with higher sales volume?

## Suggested KPI definitions
- **Delivered Sales:** sum of `order_items.line_total` for orders whose status is `Delivered`.
- **Delivered Orders:** count of distinct order IDs with status `Delivered`.
- **Average Order Value:** Delivered Sales / Delivered Orders.
- **Return Rate:** Returned orders / total orders. State the denominator clearly.
- **Payment Success Rate:** successful payments / total payments.
- **Indicative Gross Profit:** delivered item revenue less estimated product cost for delivered items. This is an estimate, not audited profit.

Avoid summing `payments.amount` and `order_items.line_total` together; they represent related values and would double-count sales.

## Deliverables to complete
- Python notebook or `.py` script with data-quality checks and EDA.
- SQL script containing queries for the business questions.
- Power BI `.pbix` file with a documented data model and dashboard.
- Short findings section with 5–8 evidence-based insights and recommendations.

## Important project note
This README describes the proposed workflow and deliverables. Complete the analysis and dashboard yourself, then update this file with the actual steps, measures, findings and screenshots you produced.
