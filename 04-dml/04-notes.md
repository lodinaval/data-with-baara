# Data Manipulation Language (DML) | IUD

## INSERT INTO
Insert values into a table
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

Updates existing values inside a table
```
UPDATE table_name
SET column1 = value,
    column2 = value
WHERE condition --optional so that you don't delete all rows
```

## DELETE FROM
Deletes values inside table
```
DELETE FROM table_name
WHERE condition
```

## TRUNCATE
Deletes all values inside table w/o deleting table
```
TRUNCATE TABLE table_name
```