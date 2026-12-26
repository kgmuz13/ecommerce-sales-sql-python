-- E-commerce KPI queries (Olist Brazilian E-Commerce, Kaggle olistbr/brazilian-ecommerce)
-- Tables: orders, order_items, order_payments, order_reviews, customers, products

-- 1. Headline KPIs
SELECT COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(p.payment_value), 2) AS total_revenue,
       ROUND(SUM(p.payment_value) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_payments p ON p.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- 2. Monthly revenue trend
SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN order_payments p ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY order_month ORDER BY order_month;

-- 3. Order status mix
SELECT order_status, COUNT(*) AS orders,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_orders
FROM orders GROUP BY order_status ORDER BY orders DESC;

-- 4. Revenue by customer state
SELECT c.customer_state,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_payments p ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state ORDER BY revenue DESC;

-- 5. Payment type mix
SELECT payment_type, COUNT(*) AS payments,
       ROUND(SUM(payment_value), 2) AS revenue,
       ROUND(AVG(payment_installments), 1) AS avg_installments
FROM order_payments GROUP BY payment_type ORDER BY revenue DESC;

-- 6. Review scores
SELECT review_score, COUNT(*) AS reviews
FROM order_reviews GROUP BY review_score ORDER BY review_score;
