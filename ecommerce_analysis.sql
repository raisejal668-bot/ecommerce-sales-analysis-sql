USE ecommerce_analysis;

# 1.How many products are available in our store?
SELECT
COUNT(*) AS total_products
FROM ecommerce_sales_analysis;

# 2.How many product categories are available?
SELECT
COUNT(DISTINCT category) AS total_categories
FROM ecommerce_sales_analysis;

# 3.What are the names of all categories?
SELECT DISTINCT category
FROM ecommerce_sales_analysis
ORDER BY category;

# 4.What is the average product price?
SELECT
ROUND(AVG(price), 2) AS average_price
FROM ecommerce_sales_analysis;

# 5.What are the cheapest and most expensive products?
SELECT
MIN(price) AS lowest_price,
MAX(price) AS highest_price
FROM ecommerce_sales_analysis;

# 6.Which products have the highest prices?
SELECT
product_name,
category,
price
FROM ecommerce_sales_analysis
ORDER BY price DESC
LIMIT 10;

# 7.Which are the top 10 most expensive products?
SELECT
    product_id,
    product_name,
    category,
    price
FROM ecommerce_sales_analysis
ORDER BY price DESC
LIMIT 10;

# 8.Which are the 10 cheapest products?
SELECT
    product_name,
    category,
    price
FROM ecommerce_sales_analysis
ORDER BY price ASC
LIMIT 10;

# 9.Which products have the highest customer ratings?
SELECT
    product_name,
    category,
    review_score,
    review_count
FROM ecommerce_sales_analysis
ORDER BY review_score DESC, review_count DESC
LIMIT 10;

# 10.Which products have ratings below 2?
SELECT
    product_name,
    category,
    review_score,
    review_count
FROM ecommerce_sales_analysis
WHERE review_score < 2
ORDER BY review_score ASC;

# 11.Which products have more than 100 customer reviews?
SELECT
    product_name,
    category,
    review_count
FROM ecommerce_sales_analysis
WHERE review_count > 100
ORDER BY review_count DESC;

# 12.Which products have both high ratings and more than 100 reviews?
SELECT
    product_name,
    category,
    review_score,
    review_count
FROM ecommerce_sales_analysis
WHERE review_score >= 4
AND review_count > 100
ORDER BY review_score DESC, review_count DESC;

# 13.How many products belong to each category?
SELECT
    category,
    COUNT(*) AS total_products
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY total_products DESC;

# 14.Which category has the highest average price?
SELECT
    category,
    ROUND(AVG(price), 2) AS average_price
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY average_price DESC;

# 15.Which category has the lowest average price?
SELECT
    category,
    ROUND(AVG(price), 2) AS average_price
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY average_price ASC;

# 16.Which category has the highest average customer rating?
SELECT
    category,
    ROUND(AVG(review_score), 2) AS average_rating
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY average_rating DESC;

# 17.Which category receives the most reviews?
SELECT
    category,
    SUM(review_count) AS total_reviews
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY total_reviews DESC;

# 18.Which categories have an average rating above 4?
SELECT
    category,
    ROUND(AVG(review_score), 2) AS average_rating
FROM ecommerce_sales_analysis
GROUP BY category
HAVING AVG(review_score) > 4;

# 19.Which products have the highest total annual sales?
SELECT
    product_id,
    product_name,
    category,
    (
        sales_month_1 +
        sales_month_2 +
        sales_month_3 +
        sales_month_4 +
        sales_month_5 +
        sales_month_6 +
        sales_month_7 +
        sales_month_8 +
        sales_month_9 +
        sales_month_10 +
        sales_month_11 +
        sales_month_12
    ) AS total_annual_sales
FROM ecommerce_sales_analysis
ORDER BY total_annual_sales DESC
LIMIT 10;

# 20.What are the total units sold by each category?
SELECT
    category,
    SUM(
        sales_month_1 +
        sales_month_2 +
        sales_month_3 +
        sales_month_4 +
        sales_month_5 +
        sales_month_6 +
        sales_month_7 +
        sales_month_8 +
        sales_month_9 +
        sales_month_10 +
        sales_month_11 +
        sales_month_12
    ) AS total_units_sold
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY total_units_sold DESC;

# 21.Which category generates the highest estimated revenue?
SELECT
    category,
    ROUND(
        SUM(
            price * (
                sales_month_1 +
                sales_month_2 +
                sales_month_3 +
                sales_month_4 +
                sales_month_5 +
                sales_month_6 +
                sales_month_7 +
                sales_month_8 +
                sales_month_9 +
                sales_month_10 +
                sales_month_11 +
                sales_month_12
            )
        ), 2
    ) AS estimated_revenue
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY estimated_revenue DESC;

# 22. Which products have high sales but low ratings?
SELECT
    product_name,
    category,
    review_score,
    review_count,
    (
        sales_month_1 +
        sales_month_2 +
        sales_month_3 +
        sales_month_4 +
        sales_month_5 +
        sales_month_6 +
        sales_month_7 +
        sales_month_8 +
        sales_month_9 +
        sales_month_10 +
        sales_month_11 +
        sales_month_12
    ) AS total_sales
FROM ecommerce_sales_analysis
WHERE review_score < 3
ORDER BY total_sales DESC
LIMIT 10;

# 23.Which products have zero sales throughout the year?
SELECT
    product_id,
    product_name,
    category,
    price
FROM ecommerce_sales_analysis
WHERE
    sales_month_1 = 0
    AND sales_month_2 = 0
    AND sales_month_3 = 0
    AND sales_month_4 = 0
    AND sales_month_5 = 0
    AND sales_month_6 = 0
    AND sales_month_7 = 0
    AND sales_month_8 = 0
    AND sales_month_9 = 0
    AND sales_month_10 = 0
    AND sales_month_11 = 0
    AND sales_month_12 = 0;
    
    # 24.Which month has the highest total sales?
    SELECT 'January' AS month, SUM(sales_month_1) AS total_sales
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'February', SUM(sales_month_2)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'March', SUM(sales_month_3)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'April', SUM(sales_month_4)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'May', SUM(sales_month_5)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'June', SUM(sales_month_6)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'July', SUM(sales_month_7)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'August', SUM(sales_month_8)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'September', SUM(sales_month_9)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'October', SUM(sales_month_10)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'November', SUM(sales_month_11)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'December', SUM(sales_month_12)
FROM ecommerce_sales_analysis

ORDER BY total_sales DESC;

# 25.Which month has the lowest total sales?
SELECT 'January' AS month, SUM(sales_month_1) AS total_sales
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'February', SUM(sales_month_2)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'March', SUM(sales_month_3)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'April', SUM(sales_month_4)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'May', SUM(sales_month_5)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'June', SUM(sales_month_6)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'July', SUM(sales_month_7)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'August', SUM(sales_month_8)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'September', SUM(sales_month_9)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'October', SUM(sales_month_10)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'November', SUM(sales_month_11)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'December', SUM(sales_month_12)
FROM ecommerce_sales_analysis

ORDER BY total_sales ASC;

# 26.Compare January and December sales.
SELECT
    SUM(sales_month_1) AS january_sales,
    SUM(sales_month_12) AS december_sales,
    SUM(sales_month_12) - SUM(sales_month_1)
        AS sales_difference
FROM ecommerce_sales_analysis;

# 27.Calculate January-to-December sales growth.
SELECT
    ROUND(
        (
            SUM(sales_month_12) -
            SUM(sales_month_1)
        ) / NULLIF(SUM(sales_month_1), 0) * 100,
        2
    ) AS sales_growth_percentage
FROM ecommerce_sales_analysis;

# 28.What is the total number of units sold during the year?
SELECT
SUM(
    sales_month_1 + sales_month_2 +
    sales_month_3 + sales_month_4 +
    sales_month_5 + sales_month_6 +
    sales_month_7 + sales_month_8 +
    sales_month_9 + sales_month_10 +
    sales_month_11 + sales_month_12
) AS total_units_sold
FROM ecommerce_sales_analysis;

# 29.What is the total estimated annual revenue?
SELECT
ROUND(
    SUM(
        price * (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        )
    ), 2
) AS total_revenue
FROM ecommerce_sales_analysis;

# 30. Which category generates the highest revenue?
SELECT
category,
ROUND(
    SUM(
        price * (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        )
    ), 2
) AS category_revenue
FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY category_revenue DESC;

# 31.Which are the top 10 revenue-generating products?
SELECT
product_id,
product_name,
category,
price,
ROUND(
    price * (
        sales_month_1 + sales_month_2 +
        sales_month_3 + sales_month_4 +
        sales_month_5 + sales_month_6 +
        sales_month_7 + sales_month_8 +
        sales_month_9 + sales_month_10 +
        sales_month_11 + sales_month_12
    ), 2
) AS estimated_revenue
FROM ecommerce_sales_analysis
ORDER BY estimated_revenue DESC
LIMIT 10;

# 32.What percentage of total revenue comes from each category?
SELECT
category,
ROUND(
    SUM(
        price * (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        )
    ), 2
) AS category_revenue,

ROUND(
    SUM(
        price * (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        )
    ) * 100 /
    SUM(SUM(
        price * (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        )
    )) OVER (), 2
) AS revenue_percentage

FROM ecommerce_sales_analysis
GROUP BY category
ORDER BY category_revenue DESC;

# 33.Rank products based on annual sales.
SELECT
product_name,
category,
total_sales,
DENSE_RANK() OVER (
    ORDER BY total_sales DESC
) AS sales_rank
FROM (
    SELECT
        product_name,
        category,
        (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        ) AS total_sales
    FROM ecommerce_sales_analysis
) AS sales_data
ORDER BY sales_rank;

# 34.Find the top 3 products in every category.
WITH ProductSales AS (
    SELECT
        product_name,
        category,
        (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        ) AS total_sales
    FROM ecommerce_sales_analysis
),

RankedProducts AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_sales DESC
        ) AS product_rank
    FROM ProductSales
)

SELECT *
FROM RankedProducts
WHERE product_rank <= 3;

# 35.Find products priced above the average price.
SELECT
product_name,
category,
price
FROM ecommerce_sales_analysis
WHERE price > (
    SELECT AVG(price)
    FROM ecommerce_sales_analysis
)
ORDER BY price DESC;

# 36.Classify products into High, Medium and Low sales.
SELECT
product_name,
category,
total_sales,
CASE
    WHEN total_sales >= 500 THEN 'High Sales'
    WHEN total_sales >= 200 THEN 'Medium Sales'
    ELSE 'Low Sales'
END AS sales_category

FROM (
    SELECT
        product_name,
        category,
        (
            sales_month_1 + sales_month_2 +
            sales_month_3 + sales_month_4 +
            sales_month_5 + sales_month_6 +
            sales_month_7 + sales_month_8 +
            sales_month_9 + sales_month_10 +
            sales_month_11 + sales_month_12
        ) AS total_sales
    FROM ecommerce_sales_analysis
) AS product_data;

# 37.Find products with ratings above their category average.
SELECT
product_name,
category,
review_score
FROM ecommerce_sales_analysis AS p
WHERE review_score > (
    SELECT AVG(review_score)
    FROM ecommerce_sales_analysis
    WHERE category = p.category
)
ORDER BY category, review_score DESC;

# 38.Find the highest-rated product in each category
WITH RankedProducts AS (
    SELECT
        product_name,
        category,
        review_score,
        review_count,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY review_score DESC, review_count DESC
        ) AS ranking
    FROM ecommerce_sales_analysis
)

SELECT
product_name,
category,
review_score,
review_count
FROM RankedProducts
WHERE ranking = 1;

# 39.Calculate total sales for every month.
SELECT 'January' AS month, SUM(sales_month_1) AS total_sales
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'February', SUM(sales_month_2)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'March', SUM(sales_month_3)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'April', SUM(sales_month_4)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'May', SUM(sales_month_5)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'June', SUM(sales_month_6)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'July', SUM(sales_month_7)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'August', SUM(sales_month_8)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'September', SUM(sales_month_9)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'October', SUM(sales_month_10)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'November', SUM(sales_month_11)
FROM ecommerce_sales_analysis

UNION ALL

SELECT 'December', SUM(sales_month_12)
FROM ecommerce_sales_analysis;

# 40.Which month has the highest revenue?
SELECT
month,
total_sales,
ROUND(total_sales * 1.0, 2) AS monthly_sales
FROM (
    SELECT 'January' AS month, SUM(sales_month_1) AS total_sales
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'February', SUM(sales_month_2)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'March', SUM(sales_month_3)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'April', SUM(sales_month_4)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'May', SUM(sales_month_5)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'June', SUM(sales_month_6)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'July', SUM(sales_month_7)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'August', SUM(sales_month_8)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'September', SUM(sales_month_9)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'October', SUM(sales_month_10)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'November', SUM(sales_month_11)
    FROM ecommerce_sales_analysis

    UNION ALL

    SELECT 'December', SUM(sales_month_12)
    FROM ecommerce_sales_analysis
) AS monthly_data
ORDER BY total_sales DESC
LIMIT 1;

# 41.Are there duplicate product IDs?
SELECT
product_id,
COUNT(*) AS duplicate_count
FROM ecommerce_sales_analysis
GROUP BY product_id
HAVING COUNT(*) > 1;

# 42.Are there any NULL values?
SELECT
COUNT(*) AS total_records,
SUM(product_id IS NULL) AS missing_product_id,
SUM(product_name IS NULL) AS missing_product_name,
SUM(category IS NULL) AS missing_category,
SUM(price IS NULL) AS missing_price,
SUM(review_score IS NULL) AS missing_rating
FROM ecommerce_sales_analysis;

# 43.Are there any products with negative prices?
SELECT *
FROM ecommerce_sales_analysis
WHERE price < 0;

# 44.Are there any invalid customer ratings?
SELECT *
FROM ecommerce_sales_analysis
WHERE review_score < 1
OR review_score > 5;

# 45.Are there any negative monthly sales quantities?
SELECT *
FROM ecommerce_sales_analysis
WHERE
sales_month_1 < 0
OR sales_month_2 < 0
OR sales_month_3 < 0
OR sales_month_4 < 0
OR sales_month_5 < 0
OR sales_month_6 < 0
OR sales_month_7 < 0
OR sales_month_8 < 0
OR sales_month_9 < 0
OR sales_month_10 < 0
OR sales_month_11 < 0
OR sales_month_12 < 0;

# 46.Create a product sales view.
CREATE VIEW product_sales_summary AS
SELECT
product_id,
product_name,
category,
price,
review_score,
review_count,
(
sales_month_1 + sales_month_2 +
sales_month_3 + sales_month_4 +
sales_month_5 + sales_month_6 +
sales_month_7 + sales_month_8 +
sales_month_9 + sales_month_10 +
sales_month_11 + sales_month_12
) AS total_units_sold
FROM ecommerce_sales_analysis;

SELECT COUNT(*) AS view_products
FROM product_sales_summary;

# 47.Create a Product Revenue View
CREATE OR REPLACE VIEW product_revenue_summary AS
SELECT
    product_id,
    product_name,
    category,
    price,
    (
        sales_month_1 + sales_month_2 +
        sales_month_3 + sales_month_4 +
        sales_month_5 + sales_month_6 +
        sales_month_7 + sales_month_8 +
        sales_month_9 + sales_month_10 +
        sales_month_11 + sales_month_12
    ) AS total_units_sold,
    ROUND(price * (
        sales_month_1 + sales_month_2 +
        sales_month_3 + sales_month_4 +
        sales_month_5 + sales_month_6 +
        sales_month_7 + sales_month_8 +
        sales_month_9 + sales_month_10 +
        sales_month_11 + sales_month_12
    ), 2) AS estimated_revenue
FROM ecommerce_sales_analysis;

SELECT *
FROM product_revenue_summary;

# 48.Display Product Revenue Summary
SELECT *
FROM product_revenue_summary;

# 49.Find Top 10 Products by Revenue
SELECT
    product_name,
    category,
    total_units_sold,
    estimated_revenue
FROM product_revenue_summary
ORDER BY estimated_revenue DESC
LIMIT 10;

# 50.Category-wise Revenue Analysis
SELECT
    category,
    SUM(estimated_revenue) AS total_revenue
FROM product_revenue_summary
GROUP BY category
ORDER BY total_revenue DESC;

# 51.Classify Products Based on Sales Performance
SELECT
    product_name,
    category,
    total_units_sold,
    CASE
        WHEN total_units_sold > 500 THEN 'High Sales'
        WHEN total_units_sold >= 200 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category
FROM product_sales_summary
ORDER BY total_units_sold DESC;

# 52.Find Products Above Average Sales
SELECT product_name, total_units_sold
FROM product_sales_summary
WHERE total_units_sold > (
    SELECT AVG(total_units_sold)
    FROM product_sales_summary
);

# 53.Find the Most Expensive Product in Each Category
SELECT *
FROM (
    SELECT *,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS product_rank
    FROM product_sales_summary
) AS ranked_products
WHERE product_rank = 1;

# 54.Rank Products by Revenue
SELECT
    product_name,
    category,
    estimated_revenue,
    DENSE_RANK() OVER (
        ORDER BY estimated_revenue DESC
    ) AS revenue_rank
FROM product_revenue_summary;

# 55.Calculate Category-wise Average Revenue
SELECT
    category,
    ROUND(AVG(estimated_revenue),2) AS average_revenue
FROM product_revenue_summary
GROUP BY category
ORDER BY average_revenue DESC;

# 56.Find Products with Above-Average Reviews
SELECT product_name, review_score
FROM ecommerce_sales_analysis
WHERE review_score > (
    SELECT AVG(review_score)
    FROM ecommerce_sales_analysis
);

# 57.Find Products with Highest Review Count
SELECT *
FROM ecommerce_sales_analysis
ORDER BY review_count DESC
LIMIT 10;

# 58.Find Products with High Sales but Low Reviews
SELECT
    product_name,
    total_units_sold,
    review_score
FROM product_sales_summary
WHERE total_units_sold > 500
AND review_score < 3;

# 59.Calculate Percentage Contribution of Each Category
SELECT
    category,
    ROUND(
        SUM(estimated_revenue) * 100 /
        (SELECT SUM(estimated_revenue)
         FROM product_revenue_summary), 2
    ) AS revenue_percentage
FROM product_revenue_summary
GROUP BY category
ORDER BY revenue_percentage DESC;

# 60.Find the Top 3 Products in Each Category
SELECT *
FROM (
    SELECT
        product_name,
        category,
        total_units_sold,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_units_sold DESC
        ) AS product_rank
    FROM product_sales_summary
) AS ranked
WHERE product_rank <= 3;

# 61.Calculate Total Sales for Each Month
SELECT
    SUM(sales_month_1) AS January,
    SUM(sales_month_2) AS February,
    SUM(sales_month_3) AS March,
    SUM(sales_month_4) AS April,
    SUM(sales_month_5) AS May,
    SUM(sales_month_6) AS June,
    SUM(sales_month_7) AS July,
    SUM(sales_month_8) AS August,
    SUM(sales_month_9) AS September,
    SUM(sales_month_10) AS October,
    SUM(sales_month_11) AS November,
    SUM(sales_month_12) AS December
FROM ecommerce_sales_analysis;

# 62.Calculate First 6 Months Sales
SELECT
    SUM(
        sales_month_1 + sales_month_2 +
        sales_month_3 + sales_month_4 +
        sales_month_5 + sales_month_6
    ) AS first_half_sales
FROM ecommerce_sales_analysis;

# 63.Calculate Last 6 Months Sales
SELECT
    SUM(
        sales_month_7 + sales_month_8 +
        sales_month_9 + sales_month_10 +
        sales_month_11 + sales_month_12
    ) AS second_half_sales
FROM ecommerce_sales_analysis;

# 64.Compare First Half vs Second Half Sales
SELECT
    SUM(sales_month_1 + sales_month_2 +
        sales_month_3 + sales_month_4 +
        sales_month_5 + sales_month_6) AS first_half,

    SUM(sales_month_7 + sales_month_8 +
        sales_month_9 + sales_month_10 +
        sales_month_11 + sales_month_12) AS second_half
FROM ecommerce_sales_analysis;

# 65.Check Duplicate Product IDs
SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM ecommerce_sales_analysis
GROUP BY product_id
HAVING COUNT(*) > 1;

# 66.Check NULL Values
SELECT *
FROM ecommerce_sales_analysis
WHERE product_id IS NULL
OR product_name IS NULL
OR category IS NULL
OR price IS NULL
OR review_score IS NULL;

# 67.Check Negative Prices
SELECT *
FROM ecommerce_sales_analysis
WHERE price < 0;

# 67.Check Invalid Review Scores
SELECT *
FROM ecommerce_sales_analysis
WHERE review_score < 0
OR review_score > 5;

# 68.Check Negative Monthly Sales
SELECT *
FROM ecommerce_sales_analysis
WHERE sales_month_1 < 0
OR sales_month_2 < 0
OR sales_month_3 < 0
OR sales_month_4 < 0
OR sales_month_5 < 0
OR sales_month_6 < 0
OR sales_month_7 < 0
OR sales_month_8 < 0
OR sales_month_9 < 0
OR sales_month_10 < 0
OR sales_month_11 < 0
OR sales_month_12 < 0;

# 69.Create an Index on Product ID
CREATE INDEX idx_product_id
ON ecommerce_sales_analysis(product_id);

# 70.Create an Index on Category
SHOW INDEXES
FROM ecommerce_sales_analysis;

# 71.Check Existing Indexes
SHOW INDEXES
FROM ecommerce_sales_analysis;

# 72.Analyze Query Performance
EXPLAIN
SELECT *
FROM ecommerce_sales_analysis
WHERE category = 'Electronics';

# 73.Find Best-Selling Category
SELECT
    category,
    SUM(total_units_sold) AS total_sales
FROM product_sales_summary
GROUP BY category
ORDER BY total_sales DESC
LIMIT 1;

# 74.Find Highest Revenue Product
SELECT
    product_name,
    category,
    estimated_revenue
FROM product_revenue_summary
ORDER BY estimated_revenue DESC
LIMIT 1;

# 75.Find Products with Zero Sales
SELECT
    product_name,
    category,
    total_units_sold
FROM product_sales_summary
WHERE total_units_sold = 0;

# 76.Find Products with High Review Scores and High Sales
SELECT
    product_name,
    category,
    review_score,
    total_units_sold
FROM product_sales_summary
WHERE review_score >= 4
AND total_units_sold > 500
ORDER BY total_units_sold DESC;

# 77.Find Products with High Review Scores and High Sales
SELECT
    product_name,
    category,
    review_score,
    total_units_sold
FROM product_sales_summary
WHERE review_score >= 4
AND total_units_sold > 500
ORDER BY total_units_sold DESC;

# 78.Create Final Business Summary
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT category) AS total_categories,
    ROUND(AVG(price),2) AS average_price,
    SUM(total_units_sold) AS total_units_sold,
    ROUND(SUM(estimated_revenue),2) AS total_estimated_revenue
FROM product_revenue_summary;