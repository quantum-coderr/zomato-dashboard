-- Which restaurants bring in the most sales?
SELECT
    restaurant_name,
    COUNT(*)                                                       AS orders,
    ROUND(SUM(order_value))                                        AS sales,
    ROUND(100 * SUM(order_value) / SUM(SUM(order_value)) OVER (), 1) AS sales_pct,
    ROUND(AVG(order_value))                                        AS avg_order_value,
    ROUND(100 * SUM(total_discount) / SUM(subtotal), 1)            AS discount_pct
FROM orders
WHERE is_delivered = 1
GROUP BY restaurant_name
ORDER BY sales DESC;

-- Which areas bring in the most sales?
SELECT
    area,
    COUNT(*)                                                       AS orders,
    ROUND(SUM(order_value))                                        AS sales,
    ROUND(100 * SUM(order_value) / SUM(SUM(order_value)) OVER (), 1) AS sales_pct,
    ROUND(AVG(order_value))                                        AS avg_order_value,
    ROUND(100 * SUM(total_discount) / SUM(subtotal), 1)            AS discount_pct
FROM orders
WHERE is_delivered = 1
GROUP BY area
ORDER BY sales DESC;
