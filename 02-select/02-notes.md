# SELECT

Select all columns from table
```
SELECT *
FROM table
```

Select specific columns from table
```
SELECT
    column1,
    column2
FROM table
```

# WHERE

Filters data based on condition given before aggregation.

```
SELECT *
FROM table
WHERE column != 10
```

# ORDER BY

Orders data based on column. Default is ascending if unspecified.
__IMPORTANT: Column order in ORDER BY is crucial, as sorting is sequential__

Order by column in ascending order
```
SELECT *
FROM table
ORDER BY column ASC
```
Order by column in descending order
```
SELECT *
FROM table
ORDER BY column DESC
```
Order by multiple columns
```
SELECT *
FROM table
ORDER BY 
    column1 DESC,
    column2 ASC
```

# GROUP BY

Combines rows with the same value. Aggregates a column by another column
__IMPORTANT: All columns in the SELECT must be either aggregated or included in the GROUP BY__

Total score by country
```
SELECT
    country, --Category
    SUM(score) --Aggregation Function
FROM table
GROUP BY country
```
Example which will raise an error since first_name isn't aggregated and isn't included in the GROUP BY.
```
SELECT
    country,
    first_name,
    SUM(score)
FROM table
GROUP BY country
```

# HAVING

Filters data after aggregation. Can only be used with GROUP BY

Select only countries with total scores greater than 800
```
SELECT
    country,
    SUM(SCORE)
FROM table
GROUP BY country
HAVING SUM(SCORE) > 800
```

In combination with WHERE.
```
SELECT
    country,
    SUM(SCORE)
FROM table
WHERE score != 0
GROUP BY country
HAVING SUM(SCORE) > 800
```

# DISTINCT
Removes duplicates (repeated values). Each value only appears ONCE

__NOTE: Don't use distinct unless it's necessary; it can slow down your query__

Return unique list of all countries
```
SELECT DISTINCT
    country
FROM table
```

# TOP / LIMIT

Restricts the number of rows returned
```
SELECT TOP 3 *
FROM table
```
In other SQL flavors
```
SELECT *
FROM table
LIMIT 3
```

# Coding Order
```
SELECT DISTINCT TOP 3
    country,
    AVG(SCORE)
FROM table
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 400
ORDER BY country ASC
```

# Execution Order
1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT DISTINCT
6. ORDER BY