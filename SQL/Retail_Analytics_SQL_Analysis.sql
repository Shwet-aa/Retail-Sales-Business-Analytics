
CREATE TABLE dim_product (
    product_key INTEGER PRIMARY KEY,
    product_id VARCHAR(50),
    product_name TEXT,
    category VARCHAR(100),
    sub_category VARCHAR(100)
);

CREATE TABLE dim_customer (
    customer_key INTEGER PRIMARY KEY,
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50)
);

CREATE TABLE dim_date (
    date_key INTEGER PRIMARY KEY,
    date DATE,
    year INTEGER,
    quarter INTEGER,
    month INTEGER,
    month_name VARCHAR(20),
    day INTEGER,
    day_name VARCHAR(20)
);

CREATE TABLE dim_geography (
    region_key INTEGER PRIMARY KEY,
    postal_code VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE fact_sales (
    row_id INTEGER PRIMARY KEY,
    order_id VARCHAR(50),
    product_key INTEGER,
    customer_key INTEGER,
    order_date_key INTEGER,
    region_key INTEGER,
    sales NUMERIC(15,2),
    quantity INTEGER,
    discount NUMERIC(8,4),
    profit NUMERIC(15,2),
    shipping_days INTEGER
);
--product relationship
SELECT COUNT(*) AS unmatched_products
FROM fact_sales f
LEFT JOIN dim_product p
    ON f.product_key = p.product_key
WHERE p.product_key IS NULL;

--customer relationship
SELECT COUNT(*) AS unmatched_customers
FROM fact_sales f
LEFT JOIN dim_customer c
    ON f.customer_key = c.customer_key
WHERE c.customer_key IS NULL;


--Validate the Date relationship
SELECT COUNT(*) AS unmatched_dates
FROM fact_sales f
LEFT JOIN dim_date d
    ON f.order_date_key = d.date_key
WHERE d.date_key IS NULL;


/*
=========================================================
PROJECT: RETAIL SALES & BUSINESS PERFORMANCE ANALYTICS
DATABASE: Retail_Analytics
TOOL: PostgreSQL
PURPOSE: Business Analysis and Dashboard Validation
=========================================================
*/


/* =====================================================
   SECTION 1: OVERALL BUSINESS PERFORMANCE
   ===================================================== */

-- 1. Overall business KPIs

SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage,
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM fact_sales;


-- 2. Customer performance KPIs

SELECT
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(
        SUM(f.sales) / COUNT(DISTINCT c.customer_id), 2
    ) AS average_sales_per_customer
FROM fact_sales f
JOIN dim_customer c
    ON f.customer_key = c.customer_key;


/* =====================================================
   SECTION 2: CATEGORY AND PRODUCT ANALYSIS
   ===================================================== */

-- 3. Sales and profit by category

SELECT
    p.category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    ROUND(
        SUM(f.profit) / NULLIF(SUM(f.sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM fact_sales f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;


-- 4. Sales and profit by sub-category

SELECT
    p.category,
    p.sub_category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category, p.sub_category
ORDER BY total_sales DESC;


-- 5. Top 10 products by profit

SELECT
    p.product_name,
    p.category,
    p.sub_category,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY
    p.product_key,
    p.product_name,
    p.category,
    p.sub_category
ORDER BY total_profit DESC
LIMIT 10;


/* =====================================================
   SECTION 3: CUSTOMER AND SEGMENT ANALYSIS
   ===================================================== */

-- 6. Sales and profit by customer segment

SELECT
    c.segment,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM fact_sales f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY c.segment
ORDER BY total_sales DESC;


-- 7. Top 10 customers by sales

SELECT
    c.customer_id,
    c.customer_name,
    c.segment,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM fact_sales f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY
    c.customer_id,
    c.customer_name,
    c.segment
ORDER BY total_sales DESC
LIMIT 10;


/* =====================================================
   SECTION 4: REGIONAL ANALYSIS
   ===================================================== */

-- 8. Sales and profit by region

SELECT
    g.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,
    ROUND(
        SUM(f.profit) / NULLIF(SUM(f.sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM fact_sales f
JOIN dim_geography g
    ON f.region_key = g.region_key
GROUP BY g.region
ORDER BY total_sales DESC;


-- 9. Top 10 states by sales

SELECT
    g.state,
    g.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_geography g
    ON f.region_key = g.region_key
GROUP BY g.state, g.region
ORDER BY total_sales DESC
LIMIT 10;


/* =====================================================
   SECTION 5: TIME-BASED ANALYSIS
   ===================================================== */

-- 10. Monthly sales and profit trend

SELECT
    d.year,
    d.month,
    d.month_name,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_date d
    ON f.order_date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;


-- 11. Year-over-year sales growth using LAG()

WITH yearly_sales AS (
    SELECT
        d.year,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_date d
        ON f.order_date_key = d.date_key
    GROUP BY d.year
),
sales_comparison AS (
    SELECT
        year,
        total_sales,
        LAG(total_sales) OVER (
            ORDER BY year
        ) AS previous_year_sales
    FROM yearly_sales
)
SELECT
    year,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_year_sales, 2) AS previous_year_sales,
    ROUND(
        (total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0) * 100, 2
    ) AS year_over_year_growth_percentage
FROM sales_comparison
ORDER BY year;


/* =====================================================
   SECTION 6: DISCOUNT AND PROFITABILITY ANALYSIS
   ===================================================== */

-- 12. Discount impact on sales and profitability

SELECT
    discount,
    COUNT(*) AS transaction_lines,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS average_profit
FROM fact_sales
GROUP BY discount
ORDER BY discount;


-- 13. Profit and loss transaction analysis

SELECT
    CASE
        WHEN profit > 0 THEN 'Profitable'
        WHEN profit < 0 THEN 'Loss Making'
        ELSE 'Zero Profit'
    END AS transaction_status,
    COUNT(*) AS transaction_lines,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM fact_sales
GROUP BY transaction_status
ORDER BY transaction_status;


/* =====================================================
   SECTION 7: SHIPPING PERFORMANCE
   ===================================================== */

-- 14. Average shipping days by shipping duration

SELECT
    shipping_days,
    COUNT(*) AS transaction_lines,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(profit), 2) AS average_profit
FROM fact_sales
GROUP BY shipping_days
ORDER BY shipping_days;


/* =====================================================
   SECTION 8: ADVANCED SQL - WINDOW FUNCTIONS
   ===================================================== */

-- 15. Rank customers by sales within each segment

WITH customer_sales AS (
    SELECT
        c.segment,
        c.customer_id,
        c.customer_name,
        SUM(f.sales) AS total_sales
    FROM fact_sales f
    JOIN dim_customer c
        ON f.customer_key = c.customer_key
    GROUP BY
        c.segment,
        c.customer_id,
        c.customer_name
)
SELECT
    segment,
    customer_name,
    ROUND(total_sales, 2) AS total_sales,
    DENSE_RANK() OVER (
        PARTITION BY segment
        ORDER BY total_sales DESC
    ) AS customer_rank
FROM customer_sales
ORDER BY segment, customer_rank;

