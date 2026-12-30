-- Did customers who got a discount on their first order come back more often?
-- Only first orders up to 30 Nov, so everyone has 60 days to return.
WITH ranked AS (
    SELECT
        customer_id,
        restaurant_name,
        order_time,
        order_date,
        subtotal,
        total_discount,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_time, order_id) AS order_no,
        LEAD(order_time) OVER (PARTITION BY customer_id ORDER BY order_time, order_id) AS next_order
    FROM orders
    WHERE is_delivered = 1
)
SELECT
    restaurant_name,
    IF(total_discount > 0, 'Yes', 'No')  AS first_order_discount,
    COUNT(*)                             AS customers,
    SUM(IF(next_order < order_time + INTERVAL 60 DAY, 1, 0)) AS came_back,
    ROUND(100 * AVG(IF(next_order < order_time + INTERVAL 60 DAY, 1, 0)), 1) AS return_pct,
    ROUND(AVG(subtotal))                 AS avg_menu_value,
    ROUND(SUM(total_discount))           AS discount_given
FROM ranked
WHERE order_no = 1
  AND order_date <= '2024-11-30'
  AND restaurant_name IN ('Aura Pizzas', 'Swaad')
GROUP BY restaurant_name, first_order_discount
ORDER BY restaurant_name, first_order_discount;
