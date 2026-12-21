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