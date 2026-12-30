-- ShopSphere: starter SQL analysis queries
-- Adjust syntax if your database uses different date functions.

-- 1. Total orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 2. Monthly delivered order count
SELECT SUBSTR(order_date, 1, 7) AS order_month, COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'Delivered'
GROUP BY SUBSTR(order_date, 1, 7)
ORDER BY order_month;

-- 3. Revenue by product category (delivered orders)
SELECT p.category, ROUND(SUM(oi.line_total), 2) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

-- 4. Top 10 customers by delivered sales
SELECT c.customer_id, c.customer_name, ROUND(SUM(oi.line_total), 2) AS sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY sales DESC
LIMIT 10;

-- 5. Return reasons
SELECT r.return_reason, COUNT(*) AS return_count
FROM returns r
GROUP BY r.return_reason
ORDER BY return_count DESC;
