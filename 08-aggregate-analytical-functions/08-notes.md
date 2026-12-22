# Aggregate Functions
Accepts multiple rows as input and outputs one result.

 Syntax | Use |
| :--- | ---: |
| COUNT(column) | Counts number of rows in column |
| SUM(column) | Returns sum of rows in column |
| AVG(column) | Returns the average of rows in column |
| MAX(column) | Returns the maximum value in the column |
| MIN(column) | Returns the minimum value in the column |

## COUNT
Counts the number of rows

This one counts NULL values as well
```
SELECT COUNT(*) FROM table
```

This one counts only rows with values and EXCLUDES NULL
```
SELECT COUNT(column_name) FROM table
```


## SUM
Calculates the sum of the rows in the column
```
SELECT SUM(column) FROM table
```

## AVG
Calculates the average of the rows in the column
```
SELECT AVG(column) FROM table
```

## MAX
Returns the maximum value of the column
```
SELECT MAX(column) FROM table
```

## MIN
Returns the minimum value of the column
```
SELECT MIN(column) FROM table
```

# Window Functions
Perform calculations (e.g. aggregation) on a specific subset of data without losing the level of details of rows. Used for data analysis

__RULES__:
1. Window functions can be used ONLY inside SELECT and GROUP BY clauses.
2. Nesting window functions is not allowed.
3. SQL executes window functions AFTER WHERE clause
4. Window functions can be used together with GROUP BY

![alt text](groupvswindow.png)

![alt text](window-syntax.png)

Aggregation has limits. It can't select details which aren't in the aggregation clause.

```
-- Find the total sales for each product
SELECT
    ProductID,
    SUM(Sales) AS total_sales
FROM Sales.Orders
GROUP BY ProductID
```

This example breaks the GROUP BY and doesn't allow extra details to be included
in the aggregation.
```
-- Find the total sales for each product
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
```

This example uses window functions which allows extra details WHILE aggregating.
```
-- Find the total sales for each product
-- Additionally provide details such as order id, order date
SELECT
    OrderID,
    OrderDate,
    ProductID,
    SUM(Sales) OVER(PARTITION BY ProductID)
FROM Sales.Orders
GROUP BY
    OrderID,
    OrderDate,
    ProductID
```

## Over Clause
Tells SQL that the function used is a window function

### PARTITION BY
Divides the set result into partitions or groups.

![alt text](partition-by.png)

__USE CASES__:

__Without PARTITION BY:__
```
SELECT SUM(Sales) OVER() FROM Sales.Orders
```

__PARTITION BY Single Column:__
```
SELECT SUM(Sales) OVER(PARTITION BY Month) FROM Sales.Orders
```

__PARTITION BY Combined-Columns:__
```
SELECT SUM(Sales) OVER(PARTITION BY Product, OrderStatus) FROM Sales.Orders
```

### ORDER BY
Sorts the data within a window

```
SELECT
    RANK() OVER(ORDER BY Sales) AS rank_sales
FROM Sales.Orders
```

### FRAME CLAUSE
Defines a subset of rows within each window that is relevant for the calculation

![alt text](frame-syntax.png)

__RULES__:
1. Frame clause can only be used with ORDER BY
2. Lower Value must be BEFORE the higher value

```
ROWS/RANGE BETWEEN CURRENT ROW/N PRECEDING/UNBOUNDED PRECEDING AND CURRENT ROW/N FOLLOWING/UNBOUNDED FOLLOWING
```

```
SELECT
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
    ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)
FROM Sales.Orders
```

__COMPACT FRAME (Shortcut)__
Works for __PRECEDING ONLY__

```
SELECT
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), -- LONGFORM
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
    ROWS 2 PRECEDING), -- SHORT FORM
    SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate
    ROWS UNBOUNDED PRECEDING) -- SHORT FORM UNBOUNDED
FROM Sales.Orders
```

__DEFAULT FRAME__
If no frame is specified and ORDER BY is used, a default frame is inputted automatically.
```
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
```
__USING WINDOW FUNCTION WITH GROUP BY__\
Step 1 - CREATE THE GROUP BY\
Step 2 - THEN DO THE WINDOW FUNCTION

```
-- Rank customers based on their total sales
SELECT
    CustomerID,
    SUM(Sales) AS total_sales,
    RANK() OVER(ORDER BY SUM(Sales) DESC) AS rank_sales
FROM Sales.Orders
GROUP BY CustomerID
```

## Aggregate Functions
![alt text](aggregate.png)

Commands were covered in the first section of these notes.

__Running Total:__ Aggregates all values from the beginning up to the current point without dropping older data

__Rolling Total:__ Aggregates all values within a fixed time windows (e.g. 30 days). As new data is added, the oldest data point gets dropped.

![alt text](running-vs-rolling.png)

__NOTE:__ Cannot use window functions inside WHERE clauses. Use SUBQUERY.

```
SELECT * FROM (
  SELECT
    DISTINCT OrderID,
    COUNT(*) OVER(PARTITION BY OrderID) order_count
  FROM Sales.OrdersArchive
)t WHERE order_count > 1
```
## Rank Functions

![alt text](rank-functions.png)

 Syntax | Use |
| :--- | ---: |
| ROW_NUMBER() OVER(ORDER BY _)| Assigns a unique number to each in a window |
| RANK() OVER(ORDER BY _)| Assign a rank to each row in a window, with gaps |
| DENSE_RANK() OVER(ORDER BY _)| Assign a rank to each row in a window, without gaps |
| CUME_DIST() OVER(ORDER BY _)| Calculates the cumulative distribution of a value within a set of values |
| PERCENT_RANK() OVER(ORDER BY _)| Returns the percentile ranking number of a row |
| NTILE(n) OVER(ORDER BY _)| Divides the rows into a specified number of approximately equal groups |


### Integer-based Ranking

### ROW_NUMBER
Assigns a unique number to each row. Doesn't handle ties.
```
ROW_NUMBER() OVER(ORDER BY SALES DESC)
```
![alt text](row-number.png)

__USE CASES:__\
__TOP-N Analysis__
```
-- Find the top highest sales for each product
SELECT * FROM (
    SELECT
        OrderID,
        ProductID,
        Sales,
        ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS rank
    FROM Sales.Orders
)t WHERE rank = 1
```
__BOTTOM-N Analysis__
```
-- Find the lowest 2 customers based on their total sales
SELECT * FROM (
    SELECT
        CustomerID,
        SUM(Sales) total_sales,
        ROW_NUMBER() OVER(ORDER BY SUM(Sales) ASC) rank
    FROM Sales.Orders
    GROUP BY CustomerID
)t WHERE rank <= 2
```
__Assigning Unique IDs__
```
-- Assign unique IDs to the rows of the OrdersArchive table
SELECT
    ROW_NUMBER() OVER(ORDER BY OrderID ASC) OrdersArchiveID,
    *
FROM Sales.OrdersArchive
```
__Removing Duplicates__
```
SELECT * FROM(
    SELECT
        ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
        *
    FROM Sales.OrdersArchive
)t WHERE rn = 1
```

### RANK
Assigns a rank to each row. Handles ties. It leaves gaps in ranking
```
RANK() OVER(ORDER BY Sales DESC)
```
![alt text](rank.png)

### DENSE_RANK
Assigns a rank to each row. Handles ties. Doesn't leave gaps in ranking.
```
DENSE_RANK() OVER(ORDER BY Sales DESC)
```
![alt text](dense-rank.png)

### NTILE()
Divides the rows into a specified number of approximately equal groups (Buckets)\
Bucket size = n rows / n buckets
```
NTILE(2) OVER(ORDER BY Sales DESC)
```
![alt text](ntile.png)

__USE CASES:__\
__Data Segmentation__
```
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
```
__Equalizing Loads__
```
-- In order to export the data, divide the orders into 2 groups
SELECT
    NTILE(2) OVER(ORDER BY OrderID ASC) buckets,
    *
FROM Sales.Orders
```

### Percentage-based Ranking

### CUME_DIST
Calculates the distribution of data points within a window. TIE RULE: Last occurrence of the same value\
CUME_DIST = Position of Row / Number of Rows
```
CUME_DIST() OVER(ORDER BY Sales DESC)
```
![alt text](cume_dist.png)

### PERCENT_RANK
Calculates the relative position of each row. TIE RULE: First occurrence of the same value\
PERCENT_RANK = Position of Row - 1 / Number of Rows - 1
```
PERCENT_RANK() OVER(ORDER BY Sales DESC)
```

## Value Functions
Access a value from another row

 Syntax | Use |
| :--- | ---: |
| LEAD(expr, offset, default) | Returns the value from a subsequent row |
| LAG(expr, offset, default) | Returns the value from the previous row |
| FIRST_VALUE(expr) | Returns the first value in a window |
| LAST_VALUE(expr) | Returns the last value in a window |

![alt text](value-function.png)



### LEAD() & LAG()
Access a value from the next row within a window.
```
LEAD(Sales, 2, 10) OVER(PARTITION BY ProductID ORDER BY OrderDate)
```
Access a value from the previous row within a window.
```
LAG(Sales, 2, 10) OVER(PARTITION BY ProductID ORDER BY OrderDate)
```
![alt text](lead-lag-syntax.png)

__USE CASES:__\
__Time Series Analysis__\
Year-over-Year (YoY) - Analyze the overall growth or decline of the business' performance overtime.\
Month-over-Month (MoM) - Analyze short-term trends and discover patterns in seasonality
```
-- Analyze the month-over-month (MoM) performance by finding the percentage change in the sales between the current month and the previous month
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
```
__Customer Retention Analysis__
Measuring customer's behavior and loyalty to help businesses build strong relationships with customers.
```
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
```

### FIRST_VALUE() & LAST_VALUE()
Access a value from the first row within a window
```
FIRST_VALUE(Sales) OVER(ORDER BY Month)
```
Access a value from the last row within a window
```
LAST_VALUE(Sales) OVER(ORDER BY Month)
```
![alt text](first-vs-last.png)

```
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
```
