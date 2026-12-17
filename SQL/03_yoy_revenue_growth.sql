WITH annual_sales AS (
    SELECT EXTRACT(YEAR FROM order_date) AS order_year,
        SUM(sales) AS revenue
    FROM public.superstore_cleaned
    GROUP BY order_year
),
previous_year AS (
    SELECT order_year,revenue,
        LAG(revenue) OVER (ORDER BY order_year) AS previous_revenue
    FROM annual_sales
)
SELECT order_year,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_revenue, 2) AS previous_revenue,
    ROUND(
        (revenue - previous_revenue) 
        / NULLIF(previous_revenue, 0) * 100, 2
    ) AS yoy_growth
FROM previous_year
ORDER BY order_year;
