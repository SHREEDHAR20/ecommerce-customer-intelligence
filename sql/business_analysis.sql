-- overall KPI
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT invoice) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT stockcode) AS total_products,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_transaction_value
FROM transactions;

-- Monthly Revenue
SELECT
    strftime('%Y-%m', invoicedate) AS year_month,
    ROUND(SUM(revenue), 2) AS revenue
FROM transactions
GROUP BY year_month
ORDER BY year_month;

-- top 10 products
SELECT
    description,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM transactions
GROUP BY description
ORDER BY total_revenue DESC
LIMIT 10;

-- revenue by country
SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM transactions
GROUP BY country
ORDER BY total_revenue DESC;

-- top customers
SELECT
    customer_id,
    COUNT(DISTINCT invoice) AS total_orders,
    SUM(quantity) AS total_items,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM transactions
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;

-- revenue by day of week
SELECT
    strftime('%w', invoicedate) AS day_number,
    CASE strftime('%w', invoicedate)
        WHEN '0' THEN 'Sunday'
        WHEN '1' THEN 'Monday'
        WHEN '2' THEN 'Tuesday'
        WHEN '3' THEN 'Wednesday'
        WHEN '4' THEN 'Thursday'
        WHEN '5' THEN 'Friday'
        WHEN '6' THEN 'Saturday'
    END AS day_of_week,
    ROUND(SUM(revenue), 2) AS revenue
FROM transactions
GROUP BY day_number
ORDER BY day_number;

-- product revenue ranking
WITH product_sales AS (
    SELECT
        description,
        ROUND(SUM(revenue), 2) AS revenue
    FROM transactions
    GROUP BY description
)

SELECT
    description,
    revenue,
    RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM product_sales
ORDER BY revenue_rank
LIMIT 20;

--month on month revenue
WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', invoicedate) AS year_month,
        SUM(revenue) AS revenue
    FROM transactions
    GROUP BY year_month
)

SELECT
    year_month,
    ROUND(revenue, 2) AS revenue,
    ROUND(
        LAG(revenue) OVER (
            ORDER BY year_month
        ),
        2
    ) AS previous_month_revenue,

    ROUND(
        (
            revenue -
            LAG(revenue) OVER (
                ORDER BY year_month
            )
        )
        /
        LAG(revenue) OVER (
            ORDER BY year_month
        )
        * 100,
        2
    ) AS mom_growth_percentage

FROM monthly_sales
ORDER BY year_month;

-- Customer Revenue Contribution

WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(revenue) AS revenue
    FROM transactions
    GROUP BY customer_id
),

ranked_customers AS (
    SELECT
        customer_id,
        revenue,

        RANK() OVER (
            ORDER BY revenue DESC
        ) AS revenue_rank,

        SUM(revenue) OVER () AS total_revenue

    FROM customer_sales
)

SELECT
    customer_id,
    ROUND(revenue, 2) AS revenue,
    revenue_rank,

    ROUND(
        revenue / total_revenue * 100,
        2
    ) AS revenue_contribution_percentage

FROM ranked_customers
ORDER BY revenue_rank
LIMIT 20;

-- Revenue by Customer Segment
SELECT
    segment,
    COUNT(*) AS customer_count,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(AVG(monetary), 2) AS average_customer_revenue,
    ROUND(AVG(frequency), 2) AS average_frequency,
    ROUND(AVG(recency), 2) AS average_recency
FROM customer_rfm
GROUP BY segment
ORDER BY total_revenue DESC;


-- =========================================================
-- MASTER ANALYTICS
-- =========================================================

-- Check transaction + RFM join

SELECT
    t.invoice,
    t.stockcode,
    t.description,
    t.quantity,
    t.invoicedate,
    t.price,
    t.customer_id,
    t.country,
    t.revenue,
    r.recency,
    r.frequency,
    r.monetary,
    r.r_score,
    r.f_score,
    r.m_score,
    r.rfm_score,
    r.segment
FROM transactions t
INNER JOIN rfm r
    ON t.customer_id = r.customer_id
LIMIT 20;


-- Create master analytics table

CREATE TABLE master_analytics AS

SELECT
    t.invoice,
    t.stockcode,
    t.description,
    t.quantity,
    t.invoicedate,
    t.price,
    t.customer_id,
    t.country,
    t.revenue,
    r.recency,
    r.frequency,
    r.monetary,
    r.r_score,
    r.f_score,
    r.m_score,
    r.rfm_score,
    r.segment
FROM transactions t
INNER JOIN rfm r
    ON t.customer_id = r.customer_id;


-- Revenue by customer segment

SELECT
    segment,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(SUM(revenue), 2) AS revenue
FROM master_analytics
GROUP BY segment
ORDER BY revenue DESC;