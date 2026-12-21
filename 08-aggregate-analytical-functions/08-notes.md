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

Without PARTITION BY:
```
SELECT SUM(Sales) OVER() FROM Sales.Orders
```

PARTITION BY Single Column:
```
SELECT SUM(Sales) OVER(PARTITION BY Month) FROM Sales.Orders
```

PARTITION BY Combined-Columns:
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

## Value Functions



