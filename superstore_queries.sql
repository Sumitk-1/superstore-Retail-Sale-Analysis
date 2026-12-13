-- =====================================================================
-- SUPERSTORE RETAIL SALES ANALYSIS (SQL PORTFOLIO QUERIES)
-- Dataset: train.csv (9,800+ Retail Orders)
-- =====================================================================

-- 1. Regional Revenue & Market Share Breakdown
SELECT 
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS avg_sale_value
FROM train
GROUP BY region
ORDER BY total_sales DESC;


-- 2. High-Performing Cities in the East Region (Revenue > $20,000)
SELECT 
    city,
    ROUND(SUM(sales), 2) AS total_sales
FROM train
WHERE region = 'East'
GROUP BY city
HAVING total_sales > 20000
ORDER BY total_sales DESC;


-- 3. Order Value Tier Segmentation (CASE WHEN)
SELECT 
    CASE 
        WHEN sales < 100 THEN 'Low (< $100)'
        WHEN sales BETWEEN 100 AND 500 THEN 'Medium ($100 - $500)'
        ELSE 'High (> $500)'
    END AS price_tier,
    COUNT(order_id) AS item_count,
    ROUND(SUM(sales), 2) AS total_sales
FROM train
GROUP BY price_tier
ORDER BY total_sales DESC;


-- 4. Regional Manager Performance (Multi-Table LEFT JOIN)
SELECT 
    t.region,
    m.manager_name,
    ROUND(SUM(t.sales), 2) AS total_sales
FROM train AS t
LEFT JOIN managers AS m
    ON t.region = m.region
GROUP BY t.region, m.manager_name
ORDER BY total_sales DESC;


-- 5. Loyal High-Spending Customers > $5,000 (Common Table Expression)
WITH higher_spenders AS (
    SELECT 
        customer_name,
        ROUND(SUM(sales), 2) AS total_spent
    FROM train
    GROUP BY customer_name
)
SELECT *
FROM higher_spenders
WHERE total_spent > 5000
ORDER BY total_spent DESC;


-- 6. #1 Top-Selling Product Sub-Category per Segment (CTE + RANK Window Function)
WITH segment_sub_sales AS (
    SELECT 
        segment,
        sub_category,
        ROUND(SUM(sales), 2) AS total_sales
    FROM train
    GROUP BY segment, sub_category
),
ranked_subs AS (
    SELECT 
        segment,
        sub_category,
        total_sales,
        RANK() OVER (PARTITION BY segment ORDER BY total_sales DESC) AS seg_rank
    FROM segment_sub_sales
)
SELECT 
    segment,
    sub_category,
    total_sales
FROM ranked_subs
WHERE seg_rank = 1
ORDER BY total_sales DESC;
