-- Query 1 - Total Revenue
SELECT ROUND(SUM(price), 2) AS total_revenue
FROM order_items;

-- Query 2 - Orders by Status
SELECT order_status, COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Query 3 - Monthly Revenue
SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS month,
       ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;

-- Query 4 - Top Categories
SELECT COALESCE(ct.product_category_name_english, 'Unknown') AS category,
       ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 5 - Top Customers
SELECT c.customer_unique_id,
       ROUND(SUM(oi.price), 2) AS total_spent,
       COUNT(DISTINCT o.order_id) AS number_of_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

-- Query 6 - Average Order Value
SELECT ROUND(AVG(order_revenue), 2) AS average_order_value
FROM (
    SELECT order_id, SUM(price) AS order_revenue
    FROM order_items
    GROUP BY order_id
);

-- Query 7 - Repeat Customers
SELECT c.customer_unique_id,
       COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;

-- Query 8 - Payment Distribution
SELECT payment_type,
       COUNT(*) AS payment_records,
       ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;

-- Query 9 - Review Distribution
SELECT review_score, COUNT(*) AS number_of_reviews
FROM reviews
GROUP BY review_score
ORDER BY review_score;

-- Query 10 - Late Deliveries
SELECT order_id, order_estimated_delivery_date,
       order_delivered_customer_date
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date > order_estimated_delivery_date;

-- Query 11 - Top Sellers
SELECT seller_id,
       ROUND(SUM(price), 2) AS total_revenue,
       COUNT(DISTINCT order_id) AS total_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 12 - Category Ranking
WITH category_revenue AS (
    SELECT COALESCE(ct.product_category_name_english, 'Unknown') AS category,
           SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct
        ON p.product_category_name = ct.product_category_name
    GROUP BY category
)
SELECT category, ROUND(revenue, 2) AS revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM category_revenue
ORDER BY revenue_rank;

