# E-commerce Revenue & Profitability Analysis

## Project Overview

An end-to-end data analytics project investigating whether revenue growth translates into sustainable profitability using historical Superstore transaction data.

The project combines PostgreSQL for data cleaning and business analysis with Power BI for interactive reporting and financial performance visualization.

## Business Problem

An e-commerce company wants to improve profitability by identifying revenue trends, inefficient discount strategies, loss-making products, regional performance differences and customer segment behaviour.

The primary objective is to determine whether increasing revenue is accompanied by improved profit margins.

## Tools and Technologies

- PostgreSQL 18
- pgAdmin 4
- Microsoft Power BI
- DAX
- Excel
- Git
- GitHub

## Dataset

- Source: Kaggle — Sample Superstore Dataset
- Period: 2014–2017
- Granularity: Order-item level
- Unique orders: 5,009
- Unique customers: 793

Dataset source: https://www.kaggle.com/datasets/vivek468/superstore-dataset-final

## Project Workflow

1. Imported transactional data into PostgreSQL.
2. Validated column data types, missing values, date ranges and potential duplicates.
3. Created a cleaned analytical SQL view.
4. Developed business KPIs and financial performance queries.
5. Performed revenue growth, product profitability and discount analysis.
6. Connected PostgreSQL directly to Power BI.
7. Created a Calendar table and DAX measures for dynamic reporting.
8. Designed an interactive three-page dashboard.
9. Validated Power BI metrics against SQL results.
10. Developed evidence-based business recommendations.

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Revenue | $2,296,919.49 |
| Total Profit | $286,409.08 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Average Order Value | $458.56 |
| Total Units Sold | 37,871 |

## SQL Analysis

The project uses:

- Aggregate functions
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- LAG()
- DATE_TRUNC()
- CASE WHEN
- NULLIF()
- Conditional filtering
- Duplicate and missing-value validation

Business analyses include monthly and annual performance, YoY and MoM revenue growth, category profitability, discount band analysis, loss-making products, regional performance and customer segment profitability.

## Dashboard

### Page 1 — Executive Overview

![Executive Overview](Screenshots/01_executive_overview.png)

Provides an overview of revenue, profit, margins, orders, customer counts, average order value and financial growth trends.

### Page 2 — Profitability & Discount Analysis

![Profitability and Discount Analysis](Screenshots/02_profitability_discount.png)

Investigates the relationship between discount levels and profitability while highlighting loss-making products and subcategories.

### Page 3 — Regional & Customer Analysis

![Regional and Customer Analysis](Screenshots/03_regional_customer_analysis.png)

Compares geographic performance, customer segment profitability and purchasing behaviour.

## Key Business Findings

1. Revenue increased by 20.36% in 2017, while profit margin declined from 13.43% to 12.74%.

2. Discount bands above 25% were associated with approximately $135,364 in combined net losses.

3. Very high discounts generated a negative profit margin of 77.40%.

4. Tables, Bookcases and Supplies generated combined losses of approximately $22,387.

5. Copiers generated the highest absolute profit of approximately $55,618.

6. The ten worst-performing product names generated combined losses of approximately $29,458.

## Business Recommendations

- Review deep-discount campaigns and introduce product-specific margin thresholds.
- Investigate loss-making subcategories and individual products.
- Evaluate opportunities to expand sales of historically high-margin products.
- Monitor revenue growth and profitability simultaneously.
- Develop targeted regional and customer segment strategies.

## Analytical Limitations

The dataset contains historical order-item records and reported profit, but does not provide a complete accounting cost breakdown or explicit return records.

The observed relationship between discount levels and profitability is associative and does not establish causation.

Recommendations should be validated using additional business information before implementation.

## How to Explore the Project

1. Download the original dataset from the provided Kaggle source.
2. Import the dataset into PostgreSQL.
3. Review and execute the SQL analysis scripts.
4. Open the Power BI report using Power BI Desktop.
5. Update the PostgreSQL connection credentials if refreshing the dataset.

## Author

Depana Joshi

Data Analytics | SQL | Power BI | Management and Data Science
