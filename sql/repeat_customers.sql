-- How much do repeat customers matter?
WITH customers AS (
    SELECT
        customer_id,
        COUNT(*)            AS orders,
        SUM(order_value)    AS sales,
        SUM(subtotal)       AS menu_value,
        SUM(total_discount) AS discount
    FROM orders
    WHERE is_delivered = 1
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN orders = 1 THEN '1 order'
        WHEN orders <= 4 THEN '2-4 orders'
        ELSE '5+ orders'
    END                                                    AS customer_group,
    COUNT(*)                                               AS customers,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)       AS customer_pct,
    SUM(orders)                                            AS orders,
    ROUND(100 * SUM(orders) / SUM(SUM(orders)) OVER (), 1) AS order_pct,
    ROUND(100 * SUM(sales) / SUM(SUM(sales)) OVER (), 1)   AS sales_pct,
    ROUND(SUM(sales) / SUM(orders))                        AS avg_order_value,
    ROUND(100 * SUM(discount) / SUM(menu_value), 1)        AS discount_pct
FROM customers
GROUP BY customer_group
ORDER BY customer_group;
