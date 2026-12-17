SELECT
    DATE_TRUNC('month', order_date)::DATE AS order_month,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin
FROM public.superstore_cleaned
GROUP BY order_month
ORDER BY order_month;