/* =============================================================================
   SQL SKIP BENCHMARK  |  Data with Baraa, files 01-16
   -----------------------------------------------------------------------------
   RULES
   - No AI, no docs, no Google, no Baraa scripts or videos.
   - Running your queries and reading error messages IS allowed. That's real work.
     Autocomplete for table and column names is fine. Looking at a table's
     columns and values before answering is fine.
   - Under each question: write your query, then tag it  -- sure / unsure / guess
   - Stuck for more than 10 minutes? Write  -- SKIP  plus one line on what you
     tried. A skip is information, not a failure.
   - Write the time you spent next to each MODULE header.

   LABELS
   [C] core   [B] boss (the hard ones)   [E] explain in a comment, no query

   SKIP RULE
   - Every question in a module right, done alone  -> skip that module's videos.
   - One or two misses                             -> rewatch only the sections I name.
   - Blank on the syntax of a [C] question         -> rewatch the module.

   SUBMITTING
   Send one module or several at a time. You get pass/fail per question with a
   one-line reason. I point at the problem; you fix it yourself.
   ============================================================================= */


-- =============================================================================
-- MODULE 01 | SELECT | MyDatabase                                  time: 10
-- =============================================================================

-- 01.1 [C] Each customer's first name, country and score. Highest score first;
--          when scores tie, sort by first name A to Z.
USE MyDatabase
SELECT first_name, country, score
FROM customers
ORDER BY score DESC, first_name ASC
--idk what you mean by scores tie sort by first name A to Z

-- 01.2 [C] Every country that has at least one customer, each listed once.
SELECT DISTINCT country
FROM customers

-- 01.3 [C] The 3 orders with the lowest sales.
SELECT TOP 3 *
FROM orders
ORDER BY sales ASC

--forgot. i put LIMIT 3 at the end lol

-- 01.4 [B] Per country: number of customers and highest score.
--          Ignore customers with a score of 0 in every calculation.
--          Keep only countries whose average score is above 450.
--          Country with the most customers first.
SELECT country, COUNT(*) AS num_of_customers, MAX(score) AS highest_score
FROM customers
WHERE score > 0
GROUP BY country
HAVING AVG(score) > 450
ORDER BY COUNT(*) DESC

-- i dont understand. there are literally 5 entries in customers so idk how u do that


-- 01.5 [E] Why can't  AVG(score) > 450  go in the WHERE clause?
--          What does WHERE filter, and what does HAVING filter?

-- Difference of WHERE is that it compares the condition before the data is aggregated
-- Whereas HAVING compares the condition after aggregation


-- =============================================================================
-- MODULE 02 | DDL | MyDatabase                                     time: 5
-- Build your own table so the course data stays untouched.
-- Don't drop it yet: Module 03 uses it.
-- =============================================================================

-- 02.1 [C] Create a table bench_products with:
--          product_id   whole number, required, primary key
--          product_name text up to 100 characters, required
--          added_on     date, optional
CREATE TABLE bench_products(
  product_id integer NOT NULL PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  added_on DATE
)

-- 02.2 [C] Add a column category (text up to 50 characters, optional).
--          Then remove the added_on column.
ALTER TABLE bench_products
ADD category VARCHAR(50)

ALTER TABLE bench_products
DROP COLUMN added_on

-- 02.3 [B] Add a column price that stores money amounts with exactly
--          2 decimal places.
ALTER TABLE bench_products
ADD price NUMERIC(10, 2)

-- =============================================================================
-- MODULE 03 | DML | MyDatabase                                     time: 20
-- Needs bench_products from Module 02, including the price column.
-- =============================================================================

-- 03.1 [C] Insert 3 products (product_id 1, 2, 3) in a single statement.
--          One of them has no category.
INSERT INTO bench_products(product_id, product_name, category)
VALUES (1, 'bencher', 'cologne'),(2, 'towel', 'groom kit'),(3, 'test3', NULL)

-- i forgot to add categories but fixed it now

-- 03.2 [C] In one statement, copy every row of customers into bench_products:
--          product_id = the customer's id + 1000, product_name = first_name,
--          category = 'from_customers', price = 10.00

-- nearly forget select statements can be used in INSERT
INSERT INTO bench_products(product_id, product_name, category, price)
SELECT
  c.id + 1000,
  c.first_name,
  'from_customers',
  10.00
FROM dbo.customers as c

-- 03.3 [C] For products with product_id above 1000: raise price by 10% and set
--          category to 'migrated', in one statement.
--          Then give every product that has no category the category 'unknown'.

-- I coulda used price * 1.1 instead. Also forgot how to use WHERE here
UPDATE bench_products
  SET category = 'migrated',
  price = price + price * 0.1
  WHERE product_id > 1000

-- Just to make sure i added the OR but the goal is just NULL
UPDATE bench_products
  SET category = 'unknown'
  WHERE category IS NULL OR category = ''

-- 03.4 [B] Delete only the products with product_id above 1000.
--          Then empty the table using the fastest method.
--          Then remove the table itself.
DELETE FROM bench_products
WHERE product_id > 1000

TRUNCATE TABLE bench_products
DROP TABLE bench_products

-- 03.5 [E] DELETE vs TRUNCATE vs DROP: one line each on what it removes and
--          when you'd pick it.
-- DELETE iterates through each row and deletes based on condition or the entire rows in the table. But SLOWER than TRUNC
-- TRUNCATE useful for deleting all rows in the table. Faster than DELETE. Takes no condition
-- DROP deletes all the table schema, indexes, columns, etc. Used for removing the table completely.  


-- =============================================================================
-- MODULE 04 | FILTERING | MyDatabase                               time: 10
-- =============================================================================

-- 04.1 [C] Customers not from Germany with a score from 0 to 750, both ends
--          included. Write it twice: once with BETWEEN, once without.

-- I forgot to add the country not Germany hehe
SELECT *
FROM customers
WHERE (score >= 0 AND score <= 750) AND country != 'Germany'

SELECT *
FROM customers
WHERE (score BETWEEN 0 AND 750) AND country != 'Germany'

-- 04.2 [C] Customers whose first name has 'r' as the second-to-last letter.
SELECT *
FROM customers
WHERE first_name LIKE '%r_'
-- Sureball

-- 04.3 [B] Customers from the USA with a score above 500, plus any customer
--          with a score below 400, but never anyone from Germany.

-- I couldnt understand the problem clearly.
SELECT *
FROM customers
WHERE (country = 'USA' AND score > 500) OR score < 400 AND country != 'Germany'

-- 04.4 [E] Does  WHERE country <> 'Germany'  return customers whose country
--          is NULL? Why or why not?
-- No it doesnt. Because NULL isnt a value that is comparable. 
-- If you want to return countries whose value is NULL use country IS NULL


-- =============================================================================
-- MODULE 05 | JOINS | MyDatabase (05.1-05.4), SalesDB (05.5)       time: 20
-- =============================================================================

-- to check tables
SELECT * FROM customers
SELECT * FROM orders

-- 05.1 [C] Every order with its customer's first name. Keep orders whose
--          customer doesn't exist. Use LEFT JOIN.

-- I initially got this wrong because I misread the problem lol.
USE MyDatabase
SELECT *
FROM orders as o
LEFT JOIN customers as c
ON c.id = o.customer_id



-- 05.2 [C] Customers who have never placed an order.

-- I initially did INNER JOIN but i realized that itll never output customers without an order,
-- since it doesn't allow NULL values. LEFT or FULL joins are good but LEFT is most appropriate
SELECT * FROM customers as c
LEFT JOIN orders as o
ON c.id = o.customer_id
WHERE o.order_id IS NULL


-- 05.3 [C] In one query: customers without orders AND orders without customers.

-- Went with a full join because we want to see both. Then i just added
-- IS NULL on and OR condition. Though I had to experiment with the JOINS before
-- finding out FULL Join is the most appropriate
SELECT * FROM customers as c
FULL JOIN orders as o
ON c.id = o.customer_id
WHERE o.order_id IS NULL OR c.id IS NULL

-- 05.4 [B] Prove with a single number how many rows a CROSS JOIN of customers
--          and orders produces. In a comment, give the formula.
-- Itll output 20. Rows of Left Table * Rows of Right Table

-- I also created a query to double check. I did this after answering how many will output.
SELECT COUNT(*) FROM customers as c
CROSS JOIN orders as o

-- 05.5 [B] SalesDB. For every order: OrderID, customer full name, product name,
--          product price, salesperson full name, Sales, and a column with
--          Quantity times product price.
--          Keep an order even if its customer, product or salesperson is missing.
--          [E] In a comment: with THIS data, does the row count change if you
--          switch every join to INNER JOIN? Could it with different data?
--          Up or down, and why?

-- The row count will not change because INNER JOINs depend on the keys used to join tables.
-- If either key is NULL on the L/R table, or there is no match, it wont include it. In this data, all JOINS
-- between Order and each dim table had matching valid keys. So it didnt remove any rows.
-- On diff. data, for example if there is a valid OrderID but NULL customerID, then the
-- number of rows WILL change. Down since it removes.

-- I initially got it wrong because I got confused by the 'Keep an order even if its customer, product or salesperson is missing.'
-- So I thought that even NULL OrderIDs count. Its like Order is the fact table and everything
-- else is a dim table. Since all OrderIDs that are NOT NULL have complete keys that pair in the JOINS,
-- An Inner JOIN wont change the rows.

USE SalesDB
SELECT 
  o.OrderID,
  CONCAT(c.FirstName, ' ', c.LastName) AS CustomerFullName,
  p.Product,
  p.Price,
  CONCAT(e.FirstName, ' ', e.LastName) AS SalesPersonFullName,
  o.Sales,
  p.Price * o.Quantity AS Product_Price_Quantity
FROM Sales.Orders as o
FULL JOIN Sales.Customers as c
ON c.CustomerID = o.CustomerID
FULL JOIN Sales.Employees as e
ON e.EmployeeID = o.SalesPersonID
FULL JOIN Sales.Products as p
ON p.ProductID = o.ProductID
WHERE OrderID is NOT NULL

-- =============================================================================
-- MODULE 06 | SET OPERATORS | SalesDB                              time: ___
-- =============================================================================


-- Check
USE SalesDB
SELECT * FROM Sales.Customers
SELECT * FROM Sales.Employees

-- 06.1 [C] First and last names of all customers and employees in one list,
--          duplicates kept, plus a column saying 'Customer' or 'Employee'.

-- For duplicates kept, it has to be union all
SELECT 
  c.FirstName AS 'FirstName',
  c.LastName AS 'LastName',
  'Customer' AS 'Type'
FROM Sales.Customers as c
UNION ALL
SELECT
  e.FirstName,
  e.LastName,
  'Employee'
FROM Sales.Employees as e

-- 06.2 [C] People (first + last name) who are employees but not customers.
--          Then, separately, people who are both.
--          [E] In a comment: Mary has a NULL last name in both tables. Is she
--          in your "both" result? Would a JOIN ON FirstName and LastName match
--          her? Explain the difference.


-- this one gets employees who are not customers. I kinda cheated here cause
-- I completely forgot about EXCEPT set operator
USE SalesDB
SELECT
  e.FirstName,
  e.LastName
FROM Sales.Employees as e
EXCEPT
SELECT 
  c.FirstName AS 'FirstName',
  c.LastName AS 'LastName'
FROM Sales.Customers as c

-- this one gets employees who are both
SELECT 
  c.FirstName AS 'FirstName',
  c.LastName AS 'LastName'
FROM Sales.Customers as c
INTERSECT
SELECT
  e.FirstName,
  e.LastName
FROM Sales.Employees as e

-- Yes she is in both result because Mary is matched on the first_name on both employees and customers.
-- It would match the first_name because it is a valid string 'Mary'. However, the last name
-- of Mary is NULL which isn't matchable. The JOIN would fail on last_name
-- JOINS append data horizontally. While SET operators append vertically.
-- IF an entry is a NULL in SET operators, it will be ignored and squished,
-- making the data incorrectly arranged.



-- 06.3 [B] OrderID, ProductID, CustomerID and Sales from Orders and
--          OrdersArchive in one result, with exact duplicates removed.
--          [E] In a comment: how many rows with UNION vs UNION ALL, and why?
--          Then: if you add a column holding the source table's name, does
--          UNION remove more duplicates or fewer? Why?


-- I had trouble with this one. Got stuck 25mins. I got stuck because i didnt 
-- check the data in Orders first.


-- UNION has 12 rows, UNION ALL has 20 rows. Because UNION returns DISTINCT
-- rows from both tables whereas, UNION ALL includes duplicates
-- fewer since adding another source table column will ensure that they
-- are distinct and make it not a duplicate.
SELECT
  o.OrderID,
  o.ProductID,
  o.CustomerID,
  o.Sales
FROM Sales.Orders as o
UNION
SELECT
  OrderID,
  ProductID,
  CustomerID,
  Sales
FROM Sales.OrdersArchive



-- 06.4 [E] What must match between the two SELECTs in a set operation, and
--          where do the result's column names come from?
-- The number of columns and data types must match. The name comes from the first
-- select query used. Careful with the arrangement of columns.


-- =============================================================================
-- MODULE 07 | STRING FUNCTIONS | MyDatabase (07.1-07.2), no table (07.3-07.4)
--                                                                  time: 25
-- =============================================================================

-- 07.1 [C] One column per customer formatted like:  MARIA (Germany)
--          (first name in uppercase, country in brackets, no stray spaces)
USE MyDatabase
SELECT
  TRIM(CONCAT(UPPER(first_name), ' (', country, ')'))
FROM customers

-- 07.2 [C] Customers whose first name has spaces at the start or end.
--          Show the name, its length, and its length after cleaning.
SELECT
  first_name,
  LEN(first_name) AS name_len,
  LEN(TRIM(first_name)) clean_name_len
FROM customers
WHERE DATALENGTH(first_name) != DATALENGTH(TRIM(first_name))

-- 07.3 [B] From the text '2026-12-04_sales_report.csv' return three columns:
--          the date part, the extension (csv), and the middle part (sales_report).
--          The middle-part expression must still work if the middle text gets
--          longer or shorter.
SELECT
  SUBSTRING('2026-12-04_sales_report.csv', 1, 10), --keep in mind 1, is the first char in the str not 0
  SUBSTRING('2026-12-04_sales_report.csv', 25, 3),
  SUBSTRING('2026-12-04_sales_report.csv', 12, LEN('2026-12-04_sales_report.csv') - 15) -- sales_report
  


-- 07.4 [B] Turn that same text into '20261204salesreport.parquet' in one expression.
SELECT
  CONCAT(
  REPLACE(SUBSTRING('2026-12-04_sales_report.csv', 1, 10), '-', ''), --20261204
  REPLACE(SUBSTRING('2026-12-04_sales_report.csv', 12, LEN('2026-12-04_sales_report.csv') - 15), '_', ''), --salesreport
  '.parquet'
  )

-- =============================================================================
-- MODULE 08 | NUMBER FUNCTIONS | no table, MyDatabase for 08.2    time: 5
-- =============================================================================

-- 08.1 [C] Round 1234.5678 to 2 decimals, to 0 decimals, and to the nearest hundred.
SELECT
  ROUND(1234.5678, 2) AS round_2_decimals,
  ROUND(1234.5678, 0) AS round_0_decimals,
  ROUND(1234.5678, -2) AS round_nearest_hundred
-- 08.2 [C] Each order's sales and how far it is from 30, always as a positive number.
USE MyDatabase
SELECT
  Sales AS Sales,
  ABS(Sales - 30) AS distance_from_30
FROM orders


-- =============================================================================
-- MODULE 09-10 | DATE & TIME (files 09, 10a-10d) | SalesDB          time: 40
-- =============================================================================

-- 09.1 [C] For each order: OrderID, OrderDate, year, month number, month name,
--          weekday name, quarter.
  USE SalesDB
  SELECT
    OrderID,
    OrderDate,
    DATEPART(YEAR, OrderDate) AS year,
    DATEPART(MONTH, OrderDate) AS month_number,
    DATENAME(MONTH, OrderDate) AS month_name,
    DATENAME(WEEKDAY, OrderDate) AS weekday_name,
    DATEPART(QUARTER, OrderDate) AS quarter
  FROM Sales.Orders

-- 09.2 [C] For each order, the number of days between ordering and shipping.
--          Then, in a second query, the average shipping days per order month.
SELECT
  OrderID,
  OrderDate,
  ShipDate,
  DATEDIFF(DAY, OrderDate, ShipDate) AS days_between_ordering_and_shipping
FROM Sales.Orders


-- i got this wrong initially because I didnt read shipdate
SELECT
  DATEPART(MONTH, OrderDate) AS month,
  CAST(AVG(CAST(DATEDIFF(DAY, OrderDate, ShipDate) AS NUMERIC(10,2))) AS NUMERIC(10,2)) AS avg_shipping_days
FROM Sales.Orders
GROUP BY DATEPART(MONTH, OrderDate)
ORDER BY DATEPART(MONTH, OrderDate)

-- 09.3 [C] For each order, CreationTime shown as:
--          - day/month/4-digit year, like 20/01/2025
--          - short month name + year, like Jan 2025
--          - a date with the time removed, done two ways (CAST and CONVERT)
--          - the first day of its month

SELECT
  FORMAT(CreationTime, 'dd/MM/yyyy'),
  CONCAT(FORMAT(CreationTime, 'MMM'), ' ', DATEPART(YEAR, CreationTime)),
  CAST(CreationTime AS DATE),
  CONVERT(DATE, CreationTime),
  CAST(DATETRUNC(MONTH, CreationTime) AS DATE)
FROM Sales.Orders

-- 09.4 [C] No table. Show:
--          - the current date and time like 2026-12-04 17:05 (24-hour)
--          - the current time like 05:05 PM (12-hour)
--          - the number 1234567.891 as 1,234,567.89
--          - the number 0.4567 as a percentage

-- INCOMPLETE
SELECT
  FORMAT(GETDATE(), 'yyyy-MM-dd HH:mm'),
  FORMAT(GETDATE(), 'hh:mm tt'), -- i almost forgot. Though im not sure whats the correct letter for am/pm
  FORMAT(1234567.891, 'N'),
  FORMAT(0.4567, 'P')
  -- I FORGOT ALSO

-- 09.5 [B] Number of orders per month, showing the month NAME, sorted in
--          calendar order (January first), not alphabetically.
USE SalesDB
SELECT
  DATENAME(MONTH, OrderDate),
  COUNT(DATENAME(MONTH, OrderDate)) AS monthly_orders
FROM Sales.Orders
GROUP BY DATEPART(MONTH, OrderDate), DATENAME(MONTH, OrderDate) --grouping the two of them wont do harm since they are the same
ORDER BY DATEPART(MONTH, OrderDate)

-- 09.6 [B] Orders that SHIPPED in the last 7 days of their month (use ShipDate).
--          Must work for any month length.
SELECT
  *
FROM Sales.Orders
WHERE DATEDIFF(DAY, ShipDate, DATETRUNC(MONTH, DATEADD(MONTH, 1, ShipDate))) <= 7

-- 09.7 [B] Each employee's age in years.
--          [E] In a comment: why can DATEDIFF(year, ...) give an age one year
--          too high, and when? (Optional extra: make it exact.)
SELECT
  DATEDIFF(YEAR, BirthDate, GETDATE()) AS employee_age
FROM Sales.Employees
-- For example, my birthday is 02/21/2003. I am 23 years old. If i get the datediff
-- of 2026 - 2003 = 23. But let's say the date is January 2027.
-- 2027 - 2003 = 24. So it adds a year.

SELECT
  DATEDIFF(DAY, BirthDate, GETDATE())/365 AS employee_age
FROM Sales.Employees
WHERE DATEDIFF(DAY, BirthDate, GETDATE()) > 365


-- 09.8 [B] No table. Check these 4 strings: '2026-02-28', '2026-02-30',
--          '2026-13-01', '20261204'. Show each string, whether it's a valid
--          date, and its value as a DATE (NULL when invalid).
--          Before running it, write your prediction in a comment.
-- Predictions: 1st valid date, 2026-02-28. 2nd is a valid date but value as a DATE ins invalid so NULL
-- 3rd is valid date format but INVALID so NULL. 4th isnt a valid date, it is a STRING

SELECT
  ISDATE('2026-02-28'),
  ISDATE('2026-02-30'),
  ISDATE('2026-13-01'),
  ISDATE('20261204')
-- =============================================================================
-- MODULE 11 | NULL FUNCTIONS | SalesDB (11.5-11.6 no table)       time: 11:50 start. 12.20 end
-- =============================================================================

-- 11.1 [C] Each customer's full name in one column. LastName can be NULL;
--          when it is, there must be no trailing space.

--Ill get back to this for now i skip.
SELECT
  TRIM(FirstName + ' ' + COALESCE(LastName, '')) AS full_name,
  DATALENGTH(TRIM(FirstName + ' ' + COALESCE(LastName, ''))) AS len
FROM Sales.Customers

-- 11.2 [C] Average Score two ways in the same query: ignoring missing scores,
--          and counting missing scores as 0.
--          [E] In a comment: when would you use each?
SELECT 
  AVG(Score) AS avg_score_with_null,
  AVG(COALESCE(Score, 0)) AS avg_score_without_null
FROM Sales.Customers

-- AVG(Score) for customers with missing scores. Whereas, AVG(COALESCE) for to include
-- customers with missing scores by replacing NULL with 0.

-- 11.3 [C] Sales per unit (Sales divided by Quantity) for each order, written
--          so it can never fail on a zero Quantity.
SELECT
  Sales/NULLIF(Quantity, 0) AS sales_per_unit
FROM Sales.Orders

-- I made NULL if quantity is 0 so that it wont fail.

-- 11.4 [B] Customers sorted by Score from highest to lowest, with missing
--          scores at the TOP.

-- idk how
SELECT 
  CustomerID,
  COALESCE(Score, 999)
FROM Sales.Customers
ORDER BY COALESCE(Score, 999) DESC

-- 11.5 [B] No table. Build these 5 values inside your query:
--          NULL, '', '   ', 'Bikes', '  Bikes '
--          Show each value, its length in bytes, and a cleaned value where
--          NULL, empty and blank all become 'unknown' and real values lose
--          their surrounding spaces.
SELECT 
  v.raw_values,
  DATALENGTH(v.raw_values) AS len,
  COALESCE(NULLIF(TRIM(v.raw_values), ''), 'unknown') AS clean_values
FROM(VALUES
  (NULL),
  (''),
  ('   '),
  ('Bikes'),
  ('  Bikes ')
) AS v(raw_values);

-- 11.6 [E] What do  Score = NULL,  NULL + 10  and  'abc' + NULL  return?
--          Why does  WHERE Score = NULL  return no rows?

-- NULL + a value is NULL.  abc + NULL is NULL, Score = NULL doesnt evaluate to
-- TRUE or FALSE so no rows are returned.


-- =============================================================================
-- MODULE 12 | CASE | SalesDB                                       time: 14:59 start 16:16 end
-- =============================================================================

-- 12.1 [C] Label each order's Sales: 'High' (60 or more), 'Medium' (30-59),
--          'Low' (under 30). Then the number of orders and total sales per
--          label, highest total first.

SELECT
  CASE
    WHEN Sales >= 60 THEN 'High'
    WHEN Sales < 60 AND Sales >= 30 THEN 'Medium'
    ELSE 'Low'
  END AS label,
  COUNT(Sales) AS num_of_orders_per_label,
  SUM(Sales) AS total_sales_per_label
FROM Sales.Orders
GROUP BY 
  CASE
    WHEN Sales >= 60 THEN 'High'
    WHEN Sales < 60 AND Sales >= 30 THEN 'Medium'
    ELSE 'Low'
  END
ORDER BY SUM(Sales) DESC

-- 12.2 [C] Map Country: Germany -> 'EU', USA -> 'NA', anything else -> 'Other'.
--          Use the short CASE form.
SELECT
  Country,
  CASE Country
    WHEN 'Germany' THEN 'EU'
    WHEN 'USA' THEN 'NA'
    ELSE 'Other'
  END
FROM Sales.Customers
-- 12.3 [C] One row per customer who has orders: total orders, plus one column per OrderStatus
--          value counting that customer's orders with that status.
--          (Check which status values exist first.)

-- I spent 20 minutes cannot get over the logic on how to use CASE WHEN here. I tried it in GROUP BY
-- but cant get it t o work
SELECT
  CustomerID,
  COUNT(*) as total_orders,
  COUNT(
    CASE 
      WHEN OrderStatus LIKE 'Shipped' THEN 1
    END
  ) AS total_shipped_orders,
  COUNT(
    CASE 
      WHEN OrderStatus LIKE 'Delivered' THEN 1
    END
  ) AS total_delivered_orders
FROM Sales.Orders
GROUP BY CustomerID

-- 12.4 [B] Customers sorted with USA first, then Germany, then everyone else;
--          inside each group, highest Score first.

SELECT
  *
FROM Sales.Customers
ORDER BY 
  CASE 
    WHEN Country LIKE 'USA' THEN 1
    WHEN Country LIKE 'Germany' THEN 2
    ELSE 3
  END, Score DESC

-- 12.5 [E] Given  CASE WHEN Sales > 20 THEN 'Medium' WHEN Sales > 50 THEN 'High'
--          ELSE 'Low' END , what label does Sales = 80 get, and why?
--          What does a CASE return when nothing matches and there's no ELSE?
-- It returns 'Medium' first since it is the first  CASE statement.
-- It returns NULL since there are no matching cases.


-- =============================================================================
-- MODULE 13 | AGGREGATE FUNCTIONS | SalesDB                        time: 16:30 start 14:46 end
-- (SalesDB on purpose: MyDatabase has too few rows to expose mistakes here.)
-- =============================================================================

-- 13.1 [C] Per customer: number of orders, total sales, average sales,
--          first order date and last order date.
SELECT
  CustomerID,
  COUNT(*) AS num_of_orders,
  SUM(Sales) AS total_sales,
  CAST(AVG(CAST(Sales AS NUMERIC(10,2))) AS NUMERIC(10,2)) AS avg_sales,
  MIN(OrderDate) AS first_order_date,
  MAX(OrderDate) AS last_order_date
FROM Sales.Orders
GROUP BY CustomerID

-- 13.2 [B] One row: total customers, customers with a score, customers without
--          a score, and the number of different countries. No WHERE clause.
SELECT
  COUNT(*) AS total_customers,
  COUNT(Score) AS customers_with_score,
  COUNT(*) - COUNT(Score) AS customers_without_score,
  COUNT(DISTINCT Country) AS num_of_diff_countries
FROM Sales.Customers

-- 13.3 [B] Per product: number of orders and average Sales rounded to
--          1 decimal, only for products with more than one order.
--          Make sure the average actually keeps its decimals: check one
--          product by hand.
SELECT
  ProductID,
  COUNT(*) AS num_of_orders,
  CAST((AVG(CAST(Sales AS NUMERIC(10,2)))) AS NUMERIC(10,1))
FROM Sales.Orders
GROUP BY ProductID
HAVING COUNT(*) > 1


-- =============================================================================
-- MODULE 14 | WINDOW BASICS | SalesDB                              time: 16:46 start 16:56 end
-- =============================================================================

-- 14.1 [C] Each order's details plus: total sales of all orders, total sales of
--          its product, and total sales of its product + OrderStatus combination.
SELECT
  *,
  SUM(Sales) OVER() total_sales,
  SUM(SALES) OVER(PARTITION BY ProductID) total_sales_by_product,
  SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) total_sales_by_product_and_order_status
FROM Sales.Orders

-- 14.2 [C] Running total of Sales per OrderStatus, in OrderDate order.
SELECT
  Sales,
  OrderStatus,
  OrderDate,
  SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate) AS total_sales_per_order_status
FROM Sales.Orders

-- 14.3 [C] For each order: the sum of Sales of the previous order, itself and
--          the next order, within its OrderStatus, in OrderDate order.
SELECT
  Sales,
  SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING)
FROM Sales.Orders

-- 14.4 [B] Customers ranked by total sales (highest = 1), using GROUP BY and a
--          window function in the same query.
SELECT
  CustomerID,
  SUM(Sales) AS total_sales,
  RANK() OVER(ORDER BY SUM(Sales) DESC) AS rank
FROM Sales.Orders
GROUP BY CustomerID

-- 14.5 [E] (a) You write  SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate)
--              with no frame. Which frame does SQL Server use, and when would
--              adding a ROWS frame give a different result?
--          (b) Why can't a window function go in WHERE, and how do you filter
--              on one anyway?

-- a: Uses default frame ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW since ORDER BY is used.
-- It would give a diff. result when you specify a diff. ROWS frame other than UNBOUNDED PRECEDING and CURRENT ROW.
-- b: Window functions only work on SELECT and GROUP by clauses. Filter by
-- putting the window function in a subquery and using WHERE clause on it.

-- =============================================================================
-- MODULE 15 | WINDOW AGGREGATIONS | SalesDB                        time: 17:03 start 17:31 end
-- =============================================================================

-- 15.1 [C] Each order with: the total number of orders, and the number of
--          orders by the same customer.
SELECT
  *,
  COUNT(*) OVER() total_orders,
  COUNT(*) OVER(PARTITION BY CustomerID) AS orders_per_customer
FROM Sales.Orders

-- 15.2 [C] Each order's share of total sales as a percentage with 2 decimals.
--          Check that it isn't 0 for every row.
SELECT
  OrderID,
  Sales,
  CAST(ROUND(CAST(Sales AS NUMERIC(10,2))/SUM(CAST(Sales AS NUMERIC(10,2))) OVER() * 100, 2) AS NUMERIC(10,2)) sales_to_part
FROM Sales.Orders
WHERE Sales != 0
-- 15.3 [C] Orders whose Sales are above the average Sales of their product.

SELECT * FROM(
  SELECT
    OrderID,
    Sales,
    AVG(Sales) OVER(PARTITION BY ProductID) avg_sales
  FROM Sales.Orders
)t WHERE Sales > avg_sales
-- 15.4 [B] In OrdersArchive: every OrderID that appears more than once, and how
--          many times. One row per OrderID. Solve it with a window function.
--          [E] In a comment: which approach would you use in production, and why?


-- WINDOW FUNCTION VERSION
SELECT * FROM (
  SELECT
    DISTINCT OrderID,
    COUNT(*) OVER(PARTITION BY OrderID) order_count
  FROM Sales.OrdersArchive
)t WHERE order_count > 1

-- GROUP BY VERSION
SELECT
  OrderID,
  COUNT(*) order_count
FROM Sales.OrdersArchive
GROUP BY OrderID
HAVING COUNT(*) > 1

-- In prod, I'd use GROUP BY and HAVING as that is 2 operations compared to WINDOW FUNCTION
-- which I have to aggregate using COUNT then collapse it further using DISTINCT.

-- 15.5 [B] Moving average of Sales per product over the current order and the
--          2 before it, in OrderDate order.
SELECT
  Sales,
  OrderDate,
  AVG(CAST(Sales AS NUMERIC(10,2))) OVER(PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM Sales.Orders

-- 15.6 [B] All employees with: their Salary, the gap to the highest Salary, and
--          a column saying 'Lowest' for whoever earns the least.

SELECT
  Salary,
  MAX(Salary) OVER() max_salary,
  MIN(Salary) OVER() min_salary,
  MAX(Salary) OVER() - Salary AS gap_to_highest_salary,
  CASE WHEN Salary = MIN(Salary) OVER() THEN 'Lowest'
  ELSE NULL
  END
FROM Sales.Employees

-- =============================================================================
-- MODULE 16 | WINDOW RANKING | SalesDB                             time: 12:38 start 12:50 end
-- =============================================================================

-- 16.1 [C] Orders ranked by Sales (highest first) with ROW_NUMBER, RANK and
--          DENSE_RANK side by side.
--          [E] In a comment: what does each one do with ties?
USE SalesDB
SELECT
  ROW_NUMBER() OVER(ORDER BY Sales DESC) row_number,
  RANK() OVER(ORDER BY Sales DESC) rank,
  DENSE_RANK() OVER(ORDER BY Sales DESC) dense_rank,
  *
FROM Sales.Orders

-- ROW_NUMBER Doesn't handle ties. RANK handles ties by leaving a gap. DENSE_RANK doesnt leave a gap

-- 16.2 [C] The top 2 orders by Sales for each product.
SELECT
  *
FROM(
  SELECT
    OrderID,
    ProductID,
    Sales,
    ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) rank
  FROM Sales.Orders
)t WHERE rank <= 2

-- 16.3 [C] The 2 customers with the lowest total sales.
SELECT
  *
FROM(
  SELECT
    CustomerID,
    SUM(Sales) total_sales,
    ROW_NUMBER() OVER(ORDER BY SUM(Sales) ASC) as rank
  FROM Sales.Orders
  GROUP BY CustomerID
)t WHERE rank <= 2

-- 16.4 [B] OrdersArchive cleaned: exactly one row per OrderID, keeping the row
--          with the most recent CreationTime.
SELECT *
FROM (
  SELECT
    ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) num_copies,
    * 
  FROM Sales.OrdersArchive
)t WHERE num_copies = 1

-- 16.5 [B] Orders split into 4 groups by Sales, labelled 'Top', 'Upper',
--          'Lower', 'Bottom' (highest sales = 'Top').
--          [E] In a comment: if 10 rows go into 4 groups, how many land in each?
SELECT
  CASE bucket
    WHEN 1 THEN 'Top'
    WHEN 2 THEN 'Upper'
    WHEN 3 THEN 'Lower'
    ELSE 'Bottom'
  END category,
  *
FROM(
  SELECT
    NTILE(4) OVER(ORDER BY Sales DESC) bucket,
    *
  FROM Sales.Orders
)t

-- 3,3,2,2

-- 16.6 [B] Products in the top 25% by Price, with each one's position shown as
--          a percentage like 25%.
SELECT
  ProductID,
  Price,
  CONCAT(percentile * 100, '%') percent_product
FROM (
  SELECT
    ProductID,
    Price,
    CUME_DIST() OVER(ORDER BY Price DESC) percentile
  FROM Sales.Products
)t WHERE percentile <= 0.25

-- 16.7 [E] You give every OrdersArchive row an ID with
--          ROW_NUMBER() OVER (ORDER BY OrderID). Running it again gives some
--          rows different IDs. Why, and how do you make the IDs stable?

-- Because some OrderIDs are the same. ROW number doesnt handle ties, so if there are ties,
-- it gives it a different number each time. Make the IDs stable through partitioning or
-- using a different key that is unique