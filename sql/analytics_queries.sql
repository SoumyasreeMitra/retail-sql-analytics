/* 
   RETAIL BUSINESS INTELLIGENCE & SQL ANALYTICS ENGINE
   Database: retail_bi
*/


/*
TOTAL REVENUE
*/

SELECT 
    SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;



/*
MONTHLY REVENUE TREND
*/

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m-01') AS month,
    SUM(p.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;



/*
MONTH-OVER-MONTH GROWTH (CTE + LAG)
*/

WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m-01') AS month,
        SUM(p.price * oi.quantity) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY month
)

SELECT 
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS previous_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100, 2
    ) AS growth_percent
FROM monthly_sales;



/*
 COUNTRY REVENUE RANKING (WINDOW FUNCTION)
*/

SELECT 
    c.country,
    SUM(p.price * oi.quantity) AS revenue,
    RANK() OVER (ORDER BY SUM(p.price * oi.quantity) DESC) AS revenue_rank
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.country;



/* 
 CUSTOMER SEGMENT CONTRIBUTION %
*/

SELECT 
    c.customer_segment,
    SUM(p.price * oi.quantity) AS revenue,
    ROUND(
        SUM(p.price * oi.quantity) * 100.0 /
        SUM(SUM(p.price * oi.quantity)) OVER (), 2
    ) AS contribution_percent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_segment;



/* 
 TOP 5 PRODUCTS BY REVENUE
*/

SELECT 
    p.product_id,
    p.category,
    SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.category
ORDER BY revenue DESC
LIMIT 5;



/* 
CUSTOMER LIFETIME VALUE (CLV)
*/

SELECT 
    c.customer_id,
    c.country,
    SUM(p.price * oi.quantity) AS lifetime_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.country
ORDER BY lifetime_value DESC
LIMIT 10;



/* 
 CATEGORY-WISE REVENUE ANALYSIS
*/

SELECT 
    p.category,
    SUM(p.price * oi.quantity) AS revenue,
    ROUND(
        SUM(p.price * oi.quantity) * 100.0 /
        SUM(SUM(p.price * oi.quantity)) OVER (), 2
    ) AS contribution_percent
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;