# ShopSphere Dataset – Data Dictionary

All records are fictional and synthetically generated for learning and portfolio use. Currency is INR (₹).

| File | Grain | Key fields | Description |
|---|---|---|---|
| customers.csv | One row per customer | customer_id | Customer profile, location, signup date and segment |
| products.csv | One row per product | product_id | Product catalog, category, price and standard cost |
| orders.csv | One row per order | order_id | Order date, customer, status, channel and shipping location |
| order_items.csv | One row per product line in an order | order_item_id | Product quantity, unit price, discount and line total |
| payments.csv | One row per order payment | payment_id | Payment date, method, status and amount |
| returns.csv | One row per returned order | return_id | Return date, reason and refund status |

## Relationships
- customers.customer_id (1) → orders.customer_id (many)
- orders.order_id (1) → order_items.order_id (many)
- products.product_id (1) → order_items.product_id (many)
- orders.order_id (1) → payments.order_id (1)
- orders.order_id (1) → returns.order_id (0 or 1)

## Important notes
- Dates use ISO format: YYYY-MM-DD.
- `discount_pct` is stored as a decimal (0.10 = 10%).
- `line_total` is the discounted line value: quantity × unit_price × (1 − discount_pct).
- Order status values include Delivered, Cancelled, Returned and Processing.
- For a simple delivered-sales measure, filter orders to `Delivered`. Decide and document whether returned orders should be excluded from net sales.
- Some payments for cancelled orders may be marked Failed. Do not assume every payment is successful.
- `standard_cost` is a fictional product cost estimate; it can be used for an indicative gross-profit analysis.
