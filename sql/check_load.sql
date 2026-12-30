SELECT
    COUNT(*)                       AS total_orders,
    SUM(is_delivered)              AS delivered_orders,
    COUNT(DISTINCT customer_id)    AS customers,
    SUM(rating IS NULL)            AS missing_ratings,
    MIN(order_date)                AS first_day,
    MAX(order_date)                AS last_day,
    SUM(IF(is_delivered = 1, order_value, 0)) AS delivered_sales
FROM orders;
