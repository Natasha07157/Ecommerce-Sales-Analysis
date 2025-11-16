--Top States by Sales

SELECT 
    state,
    ROUND(SUM(sales),2) AS total_sales
FROM sales
GROUP BY state
ORDER BY total_sales DESC;

-- Top Customers by Revenue

SELECT *
FROM (
    SELECT 
        customer_id,
        customer_name,
        ROUND(SUM(sales), 2) AS total_revenue
    FROM sales
    GROUP BY customer_id, customer_name
) AS t
ORDER BY t.total_revenue DESC;



--Monthly Sales Trend
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS total_sales
FROM sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

--Profit Analysis
SELECT 
    category,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit
FROM sales
GROUP BY category
ORDER BY total_profit DESC;

--Category-Wise Sales
SELECT 
    category,
    ROUND(SUM(sales), 2) AS category_sales,
    SUM(quantity) AS total_quantity_sold
FROM sales
GROUP BY category
ORDER BY category_sales DESC;

--ROI or Discount Analysis
SELECT 
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS ROI_percentage
FROM sales
GROUP BY category
HAVING total_sales > 0
ORDER BY ROI_percentage DESC;

--Distinct Product Per Category 
SELECT 
    category,
    COUNT(DISTINCT product_name) AS distinct_products
FROM sales
GROUP BY category
ORDER BY distinct_products DESC;

--Top Products by Profit
SELECT 
    product_name,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;
