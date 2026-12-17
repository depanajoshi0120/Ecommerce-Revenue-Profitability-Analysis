
-- =====================================================
-- PROJECT: E-commerce Revenue & Profitability Analysis
-- PHASE 1: Data Cleaning and Validation
-- Database: ecommerce_profitability
-- =====================================================

-- 1. Inspect the original dataset

SELECT *
FROM public.superstore
LIMIT 10;


-- 2. Check total records

SELECT COUNT(*) AS total_records
FROM public.superstore;


-- 3. Check for duplicate primary keys

SELECT row_id, COUNT(*) AS duplicate_count
FROM public.superstore
GROUP BY row_id
HAVING COUNT(*) > 1;


-- 4. Check missing values in important columns

SELECT
    COUNT(*) FILTER (
        WHERE order_id IS NULL OR TRIM(order_id) = ''
    ) AS missing_order_ids,
    COUNT(*) FILTER (
        WHERE customer_id IS NULL OR TRIM(customer_id) = ''
    ) AS missing_customer_ids,
    COUNT(*) FILTER (
        WHERE order_date IS NULL
    ) AS missing_order_dates,
    COUNT(*) FILTER (
        WHERE sales IS NULL
    ) AS missing_sales,
    COUNT(*) FILTER (
        WHERE profit IS NULL
    ) AS missing_profit,
    COUNT(*) FILTER (
        WHERE discount IS NULL
    ) AS missing_discount,
    COUNT(*) FILTER (
        WHERE quantity IS NULL
    ) AS missing_quantity
FROM public.superstore;


-- 5. Validate numerical ranges

SELECT
    COUNT(*) FILTER (
        WHERE sales <= 0
    ) AS invalid_sales,
    COUNT(*) FILTER (
        WHERE quantity <= 0
    ) AS invalid_quantity,
    COUNT(*) FILTER (
        WHERE discount < 0 OR discount > 1
    ) AS invalid_discount
FROM public.superstore;


-- 6. Validate shipping dates

SELECT
    COUNT(*) FILTER (
        WHERE ship_date IS NULL
    ) AS missing_ship_dates,
    COUNT(*) FILTER (
        WHERE ship_date < order_date
    ) AS invalid_ship_dates
FROM public.superstore;


-- 7. Identify dataset date range

SELECT
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order,
    MIN(ship_date) AS first_shipment,
    MAX(ship_date) AS last_shipment
FROM public.superstore;


-- 8. Validate product categories

SELECT DISTINCT category
FROM public.superstore;


-- 9. Validate category and subcategory combinations

SELECT
    category,
    sub_category,
    COUNT(*) AS total_records
FROM public.superstore
GROUP BY category, sub_category
ORDER BY category, sub_category;


-- 10. Validate regions and customer segments

SELECT
    region,
    segment,
    COUNT(*) AS total_records
FROM public.superstore
GROUP BY region, segment
ORDER BY region, segment;


-- 11. Identify potential business-level duplicates

SELECT
    order_id,
    product_id,
    sales,
    quantity,
    discount,
    profit,
    COUNT(*) AS duplicate_count
FROM public.superstore
GROUP BY
    order_id,
    product_id,
    sales,
    quantity,
    discount,
    profit
HAVING COUNT(*) > 1;


-- 12. Investigate suspected duplicate records

SELECT *
FROM public.superstore
WHERE row_id IN (3406, 3407);


-- 13. Create cleaned analytical view
-- Row IDs 3406 and 3407 have identical non-ID values.
-- Row 3407 is excluded as a suspected duplicate.
-- Original data is preserved.
-- Duplicate status could not be independently verified.

CREATE OR REPLACE VIEW public.superstore_cleaned AS
SELECT *
FROM public.superstore
WHERE row_id <> 3407;


-- 14. Validate the cleaned view

SELECT
    (SELECT COUNT(*) FROM public.superstore)
        AS original_rows,
    (SELECT COUNT(*) FROM public.superstore_cleaned)
        AS cleaned_rows;
