SELECT
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin,
    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value
FROM public.superstore_cleaned
GROUP BY segment
ORDER BY total_profit DESC;