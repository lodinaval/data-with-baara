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

This one counts only rows with values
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

![alt text](groupvswindow.png)


