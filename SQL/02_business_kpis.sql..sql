
-- =====================================================
-- PROJECT: E-commerce Revenue & Profitability Analysis
-- PHASE 2: Business KPI Analysis
-- =====================================================

-- Business Question 1:
-- What is the overall financial performance?

SELECT
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS total_units_sold,
    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM public.superstore_cleaned;


-- Business Question 2:
-- How has financial performance changed annually?

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin
FROM public.superstore_cleaned
GROUP BY order_year
ORDER BY order_year;


-- Business Question 3:
-- Which product categories generate the most revenue
-- and profit?

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM public.superstore_cleaned
GROUP BY category
ORDER BY total_revenue DESC;
