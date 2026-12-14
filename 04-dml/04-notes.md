# Data Manipulation Language (DML) | IUD

## INSERT INTO
Insert values into a table. __Remember that YOU CAN USE SELECT__
__Note: num. of columns = the num. of values to be inserted__

```
INSERT INTO table_name(column1, column2, column3,...)
VALUES (value1, value2, value3,...)
```
You can also select values from table and insert into another table
```
INSERT INTO persons (id, first_name, birth_date, phone)
SELECT
    id,
    first_name,
    NULL,
    'Unknown'
FROM customers
```

## UPDATE

Updates existing values inside a table. __Remember to use SET and WHERE__
```
UPDATE table_name
SET column1 = value,
    column2 = value
WHERE condition --optional so that you don't delete all rows
```

## DELETE FROM
Iterates through each row and deletes based on condition. Can use without WHERE clause. 
```
DELETE FROM table_name
WHERE condition
```

## TRUNCATE
Deletes all values inside table w/o deleting table. If you need to delete all rows inside a table, use TRUNCATE as it is faster.
```
TRUNCATE TABLE table_name
```