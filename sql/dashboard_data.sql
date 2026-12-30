-- One row per delivered order, for Tableau
WITH customers AS (
    SELECT
        customer_id,
        ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_no,
        COUNT(*) AS total_orders
    FROM orders
    WHERE is_delivered = 1
    GROUP BY customer_id
)
SELECT
    o.order_id,
    o.order_date,
    o.order_hour,
    o.restaurant_name,
    o.area,
    c.customer_no,
    IF(c.total_orders > 1, 'Repeat', 'One-time') AS customer_type,
    o.subtotal,
    o.total_discount,
    o.order_value,
    o.rating
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.is_delivered = 1
ORDER BY o.order_time, o.order_id;
