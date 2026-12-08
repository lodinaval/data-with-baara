# Combining Data
There are multiple ways to combine data. If combining columns, use JOINS. If combining rows, use SET.

![alt text](overview.png)

# CHEAT SHEET
![alt text](cheat-sheet.png)


# JOINS
To join two tables, a key is needed. A key is a column that connects the two tables. In the reference image, we use column _id_ to connect the two tables.

![alt text](join-overview.png)

## When are joins used?
1. Combining Data - combine normalized tables into one big view.
2. Data Enrichment - add extra information using another table.
3. Check for existence - checking if data has info from another table.

![alt text](type-of-joins.png)

## TYPES OF JOINS
This section entails the different types of joins. For simpler reading, left tables will be abbreviated as _LT_ and right tables as _RT_. 
* __If no type of join is specified, default is INNER JOIN.__ 
* Best practice is to alway specify the type of join.
* Order of tables MATTER for Left and Right Joins.
* Assume _id_ is the key columns for both tables.

![alt text](basic-join-types.png)

![alt text](advanced-join-types.png)

```
TABLE 1
TYPE OF JOIN TABLE 2
ON --(Optional) depending on the type of join
```

### INNER JOIN
Usually used for finding the intersection between two tables. If there are no matches between the two tables, it'll be dropped.
![alt text](inner-join.png)
```
SELECT * FROM A
INNER JOIN B
ON A.id = B.id
```

### LEFT JOIN
Usually used for enrichment of a table. LT will be enriched by RT.
![alt text](left-join.png)
```
SELECT * FROM A
LEFT JOIN B
ON A.id = B.id
```

### RIGHT JOIN
LEFT join but flipped. Rarely use this.
![alt text](right-join.png)
```
SELECT * FROM A
RIGHT JOIN B
ON A.id = B.id
```

You can also rewrite the RIGHT JOIN as a LEFT JOIN by switching columns.

![alt text](right-join-alt.png)

```
SELECT * FROM B
LEFT JOIN A
ON A.id = B.id
```

### FULL JOIN
Combine both tables regardless of matches.
![alt text](full-join.png)
```
SELECT * FROM A
FULL JOIN B
ON A.id = B.id
```

### LEFT ANTI-JOIN
Use this for getting LT without matching pairs from RT.
![alt text](left-anti-join.png)
```
SELECT * FROM A
LEFT JOIN B
ON A.id = B.id
WHERE B.id IS NULL
```

### RIGHT ANTI-JOIN
LEFT ANTI-JOIN but flipped. Rarely use this as well.
![alt text](right-anti-join.png)
```
SELECT * FROM A
RIGHT JOIN B
ON A.id = B.id
WHERE A.id IS NULL
```
You can also rewrite the RIGHT ANTI JOIN as a LEFT ANTI JOIN by switching columns.

![alt text](right-anti-join-alt.png)

```
SELECT * FROM B
LEFT JOIN A
ON A.id = B.id
WHERE A.id IS NULL
```

### FULL ANTI-JOIN
Get all results non-matching pairs from LT and RT.
![alt text](full-anti-join.png)
```
SELECT * FROM A
FULL JOIN B
ON A.id = B.id
WHERE A.id IS NULL OR B.id IS NULL
```

### CROSS JOIN
Get all possible combinations.
![alt text](cross-join.png)
```
SELECT * FROM A
CROSS JOIN B
```

## COMBINING MULTIPLE TABLES
For multiple tables, we usually pick one master table as reference then use LEFT JOINS. Why? Because it is more flexible to control what you pick with the WHERE clause than INNER JOIN.

![alt text](join-multiple-tables.png)

```
SELECT * FROM orders
LEFT JOIN customers ON customers.order_id = orders.id
LEFT JOIN products ON products.id = orders.product_id
```

# SET OPERATORS
SET operators are used to combine rows based on columns. This section entails the different types of set operators and rules.

```
QUERY 1
SET OPERATOR
QUERY 2
```

```
SELECT
    first_name
    last_name
FROM customers
JOIN clause
WHERE clause
GROUP BY clause
UNION --set operator example
SELECT
    first_name
    last_name
FROM employees
JOIN clause
WHERE clause
GROUP BY clause

ORDER BY clause --order clause at the end
```

## SET Rules
1. SET operator can be used in almost ALL clauses
2. ORDER BY is allowed only ONCE at the end of the query
3. Number of columns in each query must be the same
4. Data types of columns in each query must be compatible
5. Order of columns in each query must be the same
6. Column names are determined by the first query
7. Check carefully! Correct syntax != correct results.


## TYPES OF SET OPERATORS
This section entails the different types of set operators.

### UNION
Returns all distinct rows from a query. Removes duplicate rows from the result

![alt text](union.png)

```
SELECT * FROM A
UNION
SELECT * FROM B
```
### UNION ALL
Returns all rows from a query with duplicates. Basically concatenating it.
![alt text](union-all.png)

```
SELECT * FROM A
UNION ALL
SELECT * FROM B
```

### EXCEPT
Returns all rows from the first query that are not found in second query. __Order of query matters__

![alt text](except.png)

```
SELECT * FROM A
EXCEPT
SELECT * FROM B
```

### INTERSECT
Returns all matching rows from both queries.

![alt text](intersect.png)

```
SELECT * FROM A
INTERSECT
SELECT * FROM B
```

## SET USE CASES

### Combine Information
Using UNION and UNION ALL. Combine data from tables w/ same columns into one big table.

![alt text](set-use-case1.png)

### Delta Detection
Using EXCEPT. Detect changes in tables. For example, adding new data to data warehouse. Check current - previous then load new results only.

![alt text](set-use-case2.png)

### Data Completeness Check
Using EXCEPT. Check if data is complete by comparing mismatches or duplicates. For example, migrating databases and checking whether there any lost records while migrating

![alt text](set-use-case3.png)