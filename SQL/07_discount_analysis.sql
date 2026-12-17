WITH discount_analysis AS (
    SELECT
        sales,
        profit,
        discount,
        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount <= 0.10 THEN 'Low Discount'
            WHEN discount <= 0.25 THEN 'Moderate Discount'
            WHEN discount <= 0.40 THEN 'High Discount'
            ELSE 'Very High Discount'
        END AS discount_group
    FROM public.superstore_cleaned
)
SELECT
    discount_group,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin,
    ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM discount_analysis
GROUP BY discount_group
ORDER BY avg_discount_pct;