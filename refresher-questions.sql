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
DROP added_on

-- 02.3 [B] Add a column price that stores money amounts with exactly
--          2 decimal places.
ALTER TABLE bench_products
ADD price NUMERIC(2)


-- =============================================================================
-- MODULE 03 | DML | MyDatabase                                     time: ___
-- Needs bench_products from Module 02, including the price column.
-- =============================================================================

-- 03.1 [C] Insert 3 products (product_id 1, 2, 3) in a single statement.
--          One of them has no category.


-- 03.2 [C] In one statement, copy every row of customers into bench_products:
--          product_id = the customer's id + 1000, product_name = first_name,
--          category = 'from_customers', price = 10.00


-- 03.3 [C] For products with product_id above 1000: raise price by 10% and set
--          category to 'migrated', in one statement.
--          Then give every product that has no category the category 'unknown'.


-- 03.4 [B] Delete only the products with product_id above 1000.
--          Then empty the table using the fastest method.
--          Then remove the table itself.


-- 03.5 [E] DELETE vs TRUNCATE vs DROP: one line each on what it removes and
--          when you'd pick it.



-- =============================================================================
-- MODULE 04 | FILTERING | MyDatabase                               time: ___
-- =============================================================================

-- 04.1 [C] Customers not from Germany with a score from 0 to 750, both ends
--          included. Write it twice: once with BETWEEN, once without.


-- 04.2 [C] Customers whose first name has 'r' as the second-to-last letter.


-- 04.3 [B] Customers from the USA with a score above 500, plus any customer
--          with a score below 400, but never anyone from Germany.


-- 04.4 [E] Does  WHERE country <> 'Germany'  return customers whose country
--          is NULL? Why or why not?



-- =============================================================================
-- MODULE 05 | JOINS | MyDatabase (05.1-05.4), SalesDB (05.5)       time: ___
-- =============================================================================

-- 05.1 [C] Every order with its customer's first name. Keep orders whose
--          customer doesn't exist. Use LEFT JOIN.


-- 05.2 [C] Customers who have never placed an order.


-- 05.3 [C] In one query: customers without orders AND orders without customers.


-- 05.4 [B] Prove with a single number how many rows a CROSS JOIN of customers
--          and orders produces. In a comment, give the formula.


-- 05.5 [B] SalesDB. For every order: OrderID, customer full name, product name,
--          product price, salesperson full name, Sales, and a column with
--          Quantity times product price.
--          Keep an order even if its customer, product or salesperson is missing.
--          [E] In a comment: with THIS data, does the row count change if you
--          switch every join to INNER JOIN? Could it with different data?
--          Up or down, and why?



-- =============================================================================
-- MODULE 06 | SET OPERATORS | SalesDB                              time: ___
-- =============================================================================

-- 06.1 [C] First and last names of all customers and employees in one list,
--          duplicates kept, plus a column saying 'Customer' or 'Employee'.


-- 06.2 [C] People (first + last name) who are employees but not customers.
--          Then, separately, people who are both.
--          [E] In a comment: Mary has a NULL last name in both tables. Is she
--          in your "both" result? Would a JOIN ON FirstName and LastName match
--          her? Explain the difference.


-- 06.3 [B] OrderID, ProductID, CustomerID and Sales from Orders and
--          OrdersArchive in one result, with exact duplicates removed.
--          [E] In a comment: how many rows with UNION vs UNION ALL, and why?
--          Then: if you add a column holding the source table's name, does
--          UNION remove more duplicates or fewer? Why?


-- 06.4 [E] What must match between the two SELECTs in a set operation, and
--          where do the result's column names come from?



-- =============================================================================
-- MODULE 07 | STRING FUNCTIONS | MyDatabase (07.1-07.2), no table (07.3-07.4)
--                                                                  time: ___
-- =============================================================================

-- 07.1 [C] One column per customer formatted like:  MARIA (Germany)
--          (first name in uppercase, country in brackets, no stray spaces)


-- 07.2 [C] Customers whose first name has spaces at the start or end.
--          Show the name, its length, and its length after cleaning.


-- 07.3 [B] From the text '2026-12-04_sales_report.csv' return three columns:
--          the date part, the extension (csv), and the middle part (sales_report).
--          The middle-part expression must still work if the middle text gets
--          longer or shorter.


-- 07.4 [B] Turn that same text into '20261204salesreport.parquet' in one expression.



-- =============================================================================
-- MODULE 08 | NUMBER FUNCTIONS | no table, MyDatabase for 08.2    time: ___
-- =============================================================================

-- 08.1 [C] Round 1234.5678 to 2 decimals, to 0 decimals, and to the nearest hundred.


-- 08.2 [C] Each order's sales and how far it is from 30, always as a positive number.



-- =============================================================================
-- MODULE 09-10 | DATE & TIME (files 09, 10a-10d) | SalesDB          time: ___
-- =============================================================================

-- 09.1 [C] For each order: OrderID, OrderDate, year, month number, month name,
--          weekday name, quarter.


-- 09.2 [C] For each order, the number of days between ordering and shipping.
--          Then, in a second query, the average shipping days per order month.


-- 09.3 [C] For each order, CreationTime shown as:
--          - day/month/4-digit year, like 20/01/2025
--          - short month name + year, like Jan 2025
--          - a date with the time removed, done two ways (CAST and CONVERT)
--          - the first day of its month


-- 09.4 [C] No table. Show:
--          - the current date and time like 2026-12-04 17:05 (24-hour)
--          - the current time like 05:05 PM (12-hour)
--          - the number 1234567.891 as 1,234,567.89
--          - the number 0.4567 as a percentage


-- 09.5 [B] Number of orders per month, showing the month NAME, sorted in
--          calendar order (January first), not alphabetically.


-- 09.6 [B] Orders that SHIPPED in the last 7 days of their month (use ShipDate).
--          Must work for any month length.


-- 09.7 [B] Each employee's age in years.
--          [E] In a comment: why can DATEDIFF(year, ...) give an age one year
--          too high, and when? (Optional extra: make it exact.)


-- 09.8 [B] No table. Check these 4 strings: '2026-02-28', '2026-02-30',
--          '2026-13-01', '20261204'. Show each string, whether it's a valid
--          date, and its value as a DATE (NULL when invalid).
--          Before running it, write your prediction in a comment.



-- =============================================================================
-- MODULE 11 | NULL FUNCTIONS | SalesDB (11.5-11.6 no table)       time: ___
-- =============================================================================

-- 11.1 [C] Each customer's full name in one column. LastName can be NULL;
--          when it is, there must be no trailing space.


-- 11.2 [C] Average Score two ways in the same query: ignoring missing scores,
--          and counting missing scores as 0.
--          [E] In a comment: when would you use each?


-- 11.3 [C] Sales per unit (Sales divided by Quantity) for each order, written
--          so it can never fail on a zero Quantity.


-- 11.4 [B] Customers sorted by Score from highest to lowest, with missing
--          scores at the TOP.


-- 11.5 [B] No table. Build these 5 values inside your query:
--          NULL, '', '   ', 'Bikes', '  Bikes '
--          Show each value, its length in bytes, and a cleaned value where
--          NULL, empty and blank all become 'unknown' and real values lose
--          their surrounding spaces.


-- 11.6 [E] What do  Score = NULL,  NULL + 10  and  'abc' + NULL  return?
--          Why does  WHERE Score = NULL  return no rows?



-- =============================================================================
-- MODULE 12 | CASE | SalesDB                                       time: ___
-- =============================================================================

-- 12.1 [C] Label each order's Sales: 'High' (60 or more), 'Medium' (30-59),
--          'Low' (under 30). Then the number of orders and total sales per
--          label, highest total first.


-- 12.2 [C] Map Country: Germany -> 'EU', USA -> 'NA', anything else -> 'Other'.
--          Use the short CASE form.


-- 12.3 [C] One row per customer who has orders: total orders, plus one column per OrderStatus
--          value counting that customer's orders with that status.
--          (Check which status values exist first.)


-- 12.4 [B] Customers sorted with USA first, then Germany, then everyone else;
--          inside each group, highest Score first.


-- 12.5 [E] Given  CASE WHEN Sales > 20 THEN 'Medium' WHEN Sales > 50 THEN 'High'
--          ELSE 'Low' END , what label does Sales = 80 get, and why?
--          What does a CASE return when nothing matches and there's no ELSE?



-- =============================================================================
-- MODULE 13 | AGGREGATE FUNCTIONS | SalesDB                        time: ___
-- (SalesDB on purpose: MyDatabase has too few rows to expose mistakes here.)
-- =============================================================================

-- 13.1 [C] Per customer: number of orders, total sales, average sales,
--          first order date and last order date.


-- 13.2 [B] One row: total customers, customers with a score, customers without
--          a score, and the number of different countries. No WHERE clause.


-- 13.3 [B] Per product: number of orders and average Sales rounded to
--          1 decimal, only for products with more than one order.
--          Make sure the average actually keeps its decimals: check one
--          product by hand.



-- =============================================================================
-- MODULE 14 | WINDOW BASICS | SalesDB                              time: ___
-- =============================================================================

-- 14.1 [C] Each order's details plus: total sales of all orders, total sales of
--          its product, and total sales of its product + OrderStatus combination.


-- 14.2 [C] Running total of Sales per OrderStatus, in OrderDate order.


-- 14.3 [C] For each order: the sum of Sales of the previous order, itself and
--          the next order, within its OrderStatus, in OrderDate order.


-- 14.4 [B] Customers ranked by total sales (highest = 1), using GROUP BY and a
--          window function in the same query.


-- 14.5 [E] (a) You write  SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate)
--              with no frame. Which frame does SQL Server use, and when would
--              adding a ROWS frame give a different result?
--          (b) Why can't a window function go in WHERE, and how do you filter
--              on one anyway?



-- =============================================================================
-- MODULE 15 | WINDOW AGGREGATIONS | SalesDB                        time: ___
-- =============================================================================

-- 15.1 [C] Each order with: the total number of orders, and the number of
--          orders by the same customer.


-- 15.2 [C] Each order's share of total sales as a percentage with 2 decimals.
--          Check that it isn't 0 for every row.


-- 15.3 [C] Orders whose Sales are above the average Sales of their product.


-- 15.4 [B] In OrdersArchive: every OrderID that appears more than once, and how
--          many times. One row per OrderID. Solve it with a window function.
--          [E] In a comment: which approach would you use in production, and why?


-- 15.5 [B] Moving average of Sales per product over the current order and the
--          2 before it, in OrderDate order.


-- 15.6 [B] All employees with: their Salary, the gap to the highest Salary, and
--          a column saying 'Lowest' for whoever earns the least.



-- =============================================================================
-- MODULE 16 | WINDOW RANKING | SalesDB                             time: ___
-- =============================================================================

-- 16.1 [C] Orders ranked by Sales (highest first) with ROW_NUMBER, RANK and
--          DENSE_RANK side by side.
--          [E] In a comment: what does each one do with ties?


-- 16.2 [C] The top 2 orders by Sales for each product.


-- 16.3 [C] The 2 customers with the lowest total sales.


-- 16.4 [B] OrdersArchive cleaned: exactly one row per OrderID, keeping the row
--          with the most recent CreationTime.


-- 16.5 [B] Orders split into 4 groups by Sales, labelled 'Top', 'Upper',
--          'Lower', 'Bottom' (highest sales = 'Top').
--          [E] In a comment: if 10 rows go into 4 groups, how many land in each?


-- 16.6 [B] Products in the top 25% by Price, with each one's position shown as
--          a percentage like 25%.


-- 16.7 [E] You give every OrdersArchive row an ID with
--          ROW_NUMBER() OVER (ORDER BY OrderID). Running it again gives some
--          rows different IDs. Why, and how do you make the IDs stable?