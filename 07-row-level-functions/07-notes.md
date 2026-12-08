# SQL Functions
Pre-built functions to manipulate data.

![alt text](function-ipo-ex.png)

# Single-Row Functions
Function which performs on one row level data only.

* Nested Functions - you can also next functions within another such as:
        ```
        LEN(LOWER(LEFT('Maria', 2)))
        ```

## String Functions

| Syntax | Use |
| :--- | ---: |
| CONCAT(column1, column2,...) | Combines multiple strings into one |
| UPPER(column_name) | Converts all characters to uppercase |
| LOWER(column_name) | Converts all characters to lowercase |
| TRIM(column_name) | Removes leading and trailing spaces |
| REPLACE(value, 'char_to_replace', 'replacement') | Replaces specific character with new character |
| LEN(string) | Counts how many characters |
| LEFT(string, num) | Extracts specific num. of chars from the start |
| RIGHT(string, num) | Extracts specific num. of chars from the end |
| SUBSTRING(string, start, length) | Extracts specific num. of chars from the start |

### CONCAT

```
SELECT
    first_name,
    country
    CONCAT(first_name, country) AS name_country
FROM customers
```

### UPPER & LOWER
```
SELECT
    first_name,
    UPPER(first_name) AS upper_name,
    LOWER(first_name) AS lower_name
FROM customers
```

### TRIM
```
-- Find customers who have leading/trailing whitespaces
SELECT * FROM customers
WHERE first_name != TRIM(first_name)
```

### REPLACE