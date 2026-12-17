SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin,
    ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM public.superstore_cleaned
GROUP BY category, sub_category
ORDER BY total_profit ASC;