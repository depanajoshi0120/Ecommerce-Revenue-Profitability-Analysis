WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date)::DATE AS order_month,
        SUM(sales) AS revenue
    FROM public.superstore_cleaned
    GROUP BY order_month
),
previous_month AS (
    SELECT
        order_month,
        revenue,
        LAG(revenue) OVER (ORDER BY order_month)
            AS previous_revenue
    FROM monthly_sales
)
SELECT
    order_month,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_revenue, 2) AS previous_revenue,
    ROUND(
        (revenue - previous_revenue)
        / NULLIF(previous_revenue, 0) * 100, 2
    ) AS mom_growth
FROM previous_month
ORDER BY order_month;