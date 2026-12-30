-- Which areas caused the sales drop from December to January?
SELECT
    area,
    ROUND(SUM(CASE WHEN order_month = '2024-12' THEN order_value ELSE 0 END)) AS dec_sales,
    ROUND(SUM(CASE WHEN order_month = '2025-01' THEN order_value ELSE 0 END)) AS jan_sales,
    ROUND(SUM(CASE WHEN order_month = '2025-01' THEN order_value ELSE -order_value END)) AS sales_change,
    MAX(order_date) AS last_order
FROM orders
WHERE is_delivered = 1
  AND order_month IN ('2024-12', '2025-01')
GROUP BY area
ORDER BY sales_change;
