-- How do sales change by month?
SELECT
    order_month,
    COUNT(*)                                             AS orders,
    ROUND(SUM(order_value))                              AS sales,
    ROUND(AVG(order_value))                              AS avg_order_value,
    ROUND(100 * SUM(total_discount) / SUM(subtotal), 1)  AS discount_pct
FROM orders
WHERE is_delivered = 1
GROUP BY order_month
ORDER BY order_month;
