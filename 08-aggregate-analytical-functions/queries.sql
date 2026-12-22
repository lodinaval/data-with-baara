USE SalesDB
-- Find the total Sales Across all orders
SELECT
    SUM(Sales) AS total_sales
FROM Sales.Orders

-- Find the total sales for each product
SELECT
    ProductID,
    SUM(Sales) AS total_sales
FROM Sales.Orders
GROUP BY ProductID

-- Find the total sales for each product (WRONG)
-- Additionally provide details such as order id, order date
SELECT
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) AS total_sales
FROM Sales.Orders
GROUP BY
    OrderID,
    OrderDate,
    ProductID

-- Find the total sales for each product
-- Additionally provide details such as order id, order date
SELECT
    ProductID,
    OrderID,
    OrderDate,
    SUM(Sales) OVER(PARTITION BY ProductId) AS total_sales_by_product
FROM Sales.Orders

-- Find the total sales across all orders
-- Find the total sales for each product
-- Find the total sales for each combination of product and order status
-- Additionally provide details such as order id, order date

SELECT
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) OVER() as total_sales,
    SUM(Sales) OVER(PARTITION BY ProductID) AS sales_per_product,
    SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) AS sales_per_product_and_status
FROM Sales.Orders

SELECT
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), -- LONGFORM
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
    ROWS 2 PRECEDING) -- SHORT FORM
FROM Sales.Orders

-- Rank customers based on their sales from highest to lowest
SELECT
    *,
    ROW_NUMBER() OVER(ORDER BY Sales DESC) AS sales_row_number,
    RANK() OVER(ORDER BY Sales DESC) AS sales_rank,
    DENSE_RANK() OVER(ORDER BY Sales DESC) AS sales_dense_rank
FROM Sales.Orders

-- Rank customers based on their total sales
USE SalesDB
SELECT
    CustomerID,
    SUM(Sales) AS total_sales,
    RANK() OVER(ORDER BY SUM(Sales) DESC) AS rank_sales
FROM Sales.Orders
GROUP BY CustomerID

-- Find the top highest sales for each product
SELECT * FROM (
    SELECT
        OrderID,
        ProductID,
        Sales,
        ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS rank
    FROM Sales.Orders
)t WHERE rank = 1

-- Find the lowest 2 customers based on their total sales
SELECT * FROM (
    SELECT
        CustomerID,
        SUM(Sales) total_sales,
        ROW_NUMBER() OVER(ORDER BY SUM(Sales) ASC) rank
    FROM Sales.Orders
    GROUP BY CustomerID
)t WHERE rank <= 2

-- Assign unique IDs to the rows of the OrdersArchive table
SELECT
    ROW_NUMBER() OVER(ORDER BY OrderID ASC) OrdersArchiveID,
    *
FROM Sales.OrdersArchive

-- Identify duplicate rows in the OrdersArchive table and return a clean result w/o duplicates
SELECT * FROM(
    SELECT
        ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
        *
    FROM Sales.OrdersArchive
)t WHERE rn = 1

-- Segment all orders into 3 categories: high, medium, and low sales
SELECT 
    *,
    CASE bucket
        WHEN 1 THEN 'High'
        WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'Low'
    END as category
FROM(
    SELECT
        Sales,
        NTILE(3) OVER(ORDER BY Sales DESC) AS bucket
    FROM Sales.Orders
)t

-- In order to export the data, divide the orders into 2 groups
SELECT
    NTILE(2) OVER(ORDER BY OrderID ASC) buckets,
    *
FROM Sales.Orders

-- Find the products that fall within the highest 40% of prices
SELECT
    *,
    CONCAT(dist_rank * 100, '%') AS percentage 
FROM (
    SELECT
        ProductID,
        Price,
        CUME_DIST() OVER(ORDER BY Price DESC) AS dist_rank
    FROM Sales.Products
)t WHERE dist_rank <= .4

-- Analyze the month-over-month (MoM) performance by finding the percentage change in the sales
-- between the current month and the previous month
SELECT
*,
current_month_sales - prev_month_sales MoM_change,
CONCAT(ROUND(CAST((current_month_sales - prev_month_sales) AS FLOAT)/prev_month_sales * 100, 2), '%') 'MoM_%'
FROM(
    SELECT
        DATEPART(MONTH, CreationTime) sale_month,
        SUM(Sales) current_month_sales,
        LAG(SUM(Sales), 1) OVER(ORDER BY DATEPART(MONTH, CreationTime) ASC) prev_month_sales
    FROM Sales.Orders
    GROUP BY DATEPART(MONTH, CreationTime)
)t

-- Analyze customer loyalty by ranking customers based on the average number 
-- of days between orders   
SELECT
    CustomerID,
    CAST(AVG(num_days_between_orders) AS NUMERIC(10,2)) avg_days_between_orders,
    RANK() OVER(ORDER BY CAST(AVG(num_days_between_orders) AS NUMERIC(10,2)) ASC) as rank
FROM(
    SELECT
        CustomerID,
        OrderDate current_order_date,
        LEAD(OrderDate, 1) OVER(PARTITION BY CustomerID ORDER BY OrderDate ASC) next_order_date,
        DATEDIFF(DAY, OrderDate, LEAD(OrderDate, 1) OVER(PARTITION BY CustomerID ORDER BY OrderDate ASC)) num_days_between_orders
    FROM Sales.Orders
)t
GROUP BY CustomerID
HAVING CAST(AVG(num_days_between_orders) AS NUMERIC(10,2)) IS NOT NULL

-- Find the lowest and highest sales for each product
SELECT
    *
FROM(
    SELECT
        ProductID,
        OrderID,
        Sales,
        FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales ASC) lowest_sale_per_product,
        LAST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales ASC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) highest_sale_per_product
    FROM Sales.Orders
)t WHERE Sales = lowest_sale_per_product OR Sales = highest_sale_per_product