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
| LEN(value) | Counts how many characters |
| LEFT(value, num) | Extracts specific num. of chars from the start |
| RIGHT(value, num) | Extracts specific num. of chars from the end |
| SUBSTRING(value, start, length) | Extracts specific num. of chars from the start |

### CONCAT
__INPUT:__\
first_name = 'Keith'\
country = 'PH'\
__OUTPUT:__\
name_country = 'Keith - PH'
```
SELECT
    CONCAT(first_name, ' - ', country) AS name_country
FROM customers
```

### UPPER & LOWER
__INPUT:__\
first_name = 'Keith'\
__OUTPUT:__\
upper_name = 'KEITH'
lower_name = 'keith'
```
SELECT
    UPPER(first_name) AS upper_name,
    LOWER(first_name) AS lower_name
FROM customers
```

### TRIM
__INPUT:__\
first_name = '    Keith '\
__OUTPUT:__\
'Keith'
```
-- Find customers who have leading/trailing whitespaces
SELECT * FROM customers
WHERE first_name != TRIM(first_name)
```

### REPLACE
__INPUT:__\
phone_number = '515-612-4853'\
__OUTPUT:__\
clean_phone = '5116124853'
```
SELECT
    REPLACE(phone_number, '-', '') AS clean_phone
FROM customers
```

### LEN
__INPUT:__\
first_name = 'Keith'\
__OUTPUT:__\
first_name_len = 5
```
SELECT
    LEN(first_name) AS first_name_len
FROM customers
```

### LEFT & RIGHT
__INPUT:__\
first_name = 'Keith'\
__OUTPUT:__\
l_name = 'Kei'\
r_name = 'th'
```
SELECT
    LEFT(first_name, 3) AS l_name,
    RIGHT(first_name, 2) AS r_name
FROM customers
```

### SUBSTRING
__INPUT:__\
first_name = 'Keith'\
__OUTPUT:__\
sub_first = 'eit'
```
SELECT
    SUBSTRING(first_name, 2, 3) AS sub_first
FROM customers
```

## Numeric Functions
| Syntax | Use |
| :--- | ---: |
| ROUND(column_name, d) | Rounds float to d decimal places |
| ABS(column_name) | Returns absolute value of number |

### ROUND
__INPUT:__\
num = 123.5164\
__OUTPUT:__\
rounded_3 = 3.516\
rounded_2 = 3.52\
rounded_1 = 3.5\
rounded_0 = 4\
rounded_hundreds = 100
```
SELECT
    ROUND(num, 3) AS rounded_3,
    ROUND(num, 2) AS rounded_2,
    ROUND(num, 1) AS rounded_1,
    ROUND(num, 0) AS rounded_0,
    ROUND(num, -2) AS rounded_hundreds
FROM orders
```

### ABS
__INPUT:__\
num1 = -21\
num2 = 21\
__OUTPUT:__\
abs_num1 = 21\
abs_num2 = 21

```
SELECT
    ABS(num1) AS abs_num1,
    ABS(num2) AS abs_num2
FROM orders
```

## Date & Time Functions

__Date:__ 2025-08-20 _yyyy-MM-dd_\
__Time:__ 18:55:45 _HH:mm:SS_\
__Timestamp__ (Postgres, MYSQL, etc.) / __Datetime2__ (SQL Server): 2025-08-20 18:55:45\
__ISO Standard:__ 2025-08-20 _yyyy-MM-dd_\
__USA Standard:__ 08-20-2025 _MM-dd-yyyy_\
__EU Standard:__ 20-08-2025 _dd-MM-yyyy_

| Syntax | Use |
| :--- | ---: |
| GETDATE() | Returns date and time during query execution |
| DAY(date) | Returns the day from date |
| MONTH(date) | Returns the month from date |
| YEAR(date) | Returns the year from date |
| DATEPART(part, date) | Returns the part from date  (month, quarter, week etc.)|
| DATENAME(part, date) | Returns the name of the part from the date  (month, quarter, week etc.)|
| DATETRUNC(part, date) | Returns the date until the specific part|
| EOMONTH(date) | Returns the last date of the month |
| FORMAT(value, 'format', [,culture]) | Formats the value into desired format |
| CONVERT(data_type, value [,style]) | Converts value data type w/ style |
| CAST(value as data_type) | Casts value into desired data type |
| DATEADD(part, interval, date) | Adds interval to part specified in date |
| DATEDIFF(part, start_date, end_date) | Finds the diff of part between start_date and end_date |
| ISDATE(value) | Validates if value is date/datetime type |

### Part Extraction

### DAY(), MONTH(), YEAR()

```
-- 2026-12-08 15:34:23
SELECT
    DAY(GETDATE()) AS day, -- 8
    MONTH(GETDATE()) AS month, -- 12
    YEAR(GETDATE()) AS year -- 2026
```
### DATEPART()
Extracts part of the date you put.

```
-- 2026-12-08 15:34:23
SELECT
    DATEPART(quarter, date), -- 4
    DATEPART(week, date) -- 49
```

### DATENAME()
Extracts the _name_ of the part of the date. __NOTE: Output is a string__
```
-- 2026-12-08 15:34:23
SELECT
    DATENAME(quarter, date), -- 'Q4'
    DATENAME(month, date), -- 'December'
    DATENAME(day, date) -- 'Tuesday'
```

### DATETRUNC()
Truncates date to the part specified. __Time resets to 00, day and month reset to 01.__
```
-- 2026-12-08 15:34:23
SELECT
    DATETRUNC(hour, date), -- 2026-12-08 15:00:00
    DATETRUNC(month, date) -- 2026-12-01 00:00:00
```

### EOMONTH()
Returns date of the end of the month

```
-- 2026-12-08 15:34:23
SELECT
    EOMONTH(date) -- 2026-12-31
```

### Format & Casting
__Formatting__ - changing the format of a value from one to another\
__Casting__ - changing the data type of a value from one to another

![alt text](cast-format-cheat-sheet.png)

### FORMAT()
Formats a value into a different format. __Note: Doesn't Change Data Type, Always Outputs String__
![alt text](date-time-format.png)
![alt text](number-format.png)

```
-- 2026-12-08 15:34:23
SELECT
    FORMAT(date, 'MM/dd/yyyy', 'ja-JP') -- 12/08/2026
    FORMAT(date, 'MM-dd'), -- 12-08
    FORMAT(date, 'ddd'), -- Tue
    FORMAT(date, 'mmm'), -- Dec
    FORMAT(date, 'dddd'), -- Tuesday
    FORMAT(date, 'mmmm'), -- December
    FORMAT(1234.56, 'D', 'fr-FR') -- 1234
```

### CONVERT()
Converts a date or time value to a diff. data type and formats the value.
![alt text](convert-style.png)
```
-- 2026-12-08 15:34:23
SELECT
    CONVERT(DATE, date), -- 2026-12-08
    CONVERT(INT, '123'), -- 123 as integer
    CONVERT(VARCHAR date, 32) -- 2026-12-08 in style 38
```

### CAST()
Casts the value as the specified data type
```
SELECT
    CAST(num AS VARCHAR(20)),
    CAST('123' AS INT),
    CAST('2023-08-12' AS DATE)
```

## Calculations
Perform calculations on date/datetime formats

### DATEADD()
Adds/subtracts to the part selected in the date
```
-- 2026-12-08 15:34:23
SELECT
    DATEADD(month, 2, date) -- 2027-02-08
    DATEADD(year, -4, date) -- 2022-12-08
```

### DATEDIFF()
Perform operations between two dates
```
-- Current Date: 2026-12-08 15:34:23
-- Order Date: 2024-02-21 09:18:22
SELECT
    DATEDIFF(day, order_date, current_date) -- 1021
    DATEDIFF(year, order_date, current_date) -- 2
```

### Validation

### ISDATE()
Checks if value is a date/datetime type. Returns 1 if yes, 0 if no.
```
-- 2026-12-08 15:34:23
SELECT
    ISDATE('2026-12-08') -- 1
    ISDATE('3') -- 0
    ISDATE('2025') -- 1
    ISDATE('12-08-2026') -- 0

```

## NULL Functions
NULL isn't True or False nor can't it be compared to 0.\
__Note: NULL != 0 or NULL != ''__


| Syntax | Use |
| :--- | ---: |
| ISNULL(value, replacement_value) | Replaces null with value |
| COALESCE(value1, value2, value3, ...) | Return the first non null-value from a list |
| NULLIF(value1, value2) | Compares two conditions, if true: NULL, else: first value |
| IS NULL | Returns TRUE if value is NULL, else FALSE|
| IS NOT NULL | Returns TRUE if value is NOT NULL, else FALSE|

#### ISNULL VS COALESCE
| ISNULL | COALESCE |
| :--- | ---: |
| Limited to two values | Unlimited |
| Fast | Slow |
| Diff. names in diff. databases | Available in all databases |
### ISNULL()
Replaces NULL value with replacement value
```
SELECT
    ISNULL(shipping_address, billing_address)
```

### COALESCE()
Returns first not NULL value from a list

In this example:
* If shipping is NOT NULL, then shipping
* If shipping is NULL, check billing, if billing is NOT NULL, then billing.
* If shipping is NULL, billing is NULL, then "N/A"
```
SELECT
    COALESCE(shipping_address, billing_address, "N/A")
```

### NULLIF()
Compare two expressions: 
* If TRUE, it returns NULL
* If FALSE, it returns first_value
```
SELECT
    NULLIF(shipping_address, 'N/A'),
    NULLIF(shipping_address, billing_address)
```

### IS NULL
If value is NULL, return TRUE. If value is NOT NULL, return FALSE.
```
SELECT
    price IS NULL
```
### IS NOT NULL
If value is NOT NULL, return TRUE. If value is NULL, return FALSE.
```
SELECT
    price IS NOT NULL
```

### NULL vs. Empty String vs. Blank Space
| | NULL | Empty String | Blank Space |
| :--- | :---: | :---: | ---: |
| Representation | NULL | '' | ' ' |
| Meaning | Unknown | Known, empty value | Known, space value |
| Data Type | Special Marker | String(0) | String(1) or more |
| Storage | Very minimal | Occupies memory | Occupies memory (each space) |
| Performance | Best | Fast | Slow |
| Comparison | IS NULL | ='' | =' '

### Data Policies
1. Only use NULLS and empty strings, but avoid blank spaces.
2. Only use NULLS and avoid empty strings/blank spaces.
3. Use 'unknown' and avoid nulls, empty strings, & blank spaces

## CASE Statement
Evaluates a series of conditions and returns a value when a condition is met. IF ELSE in programming

Full Format:
```
CASE 
    WHEN condition1 THEN result1
    WHEN condition1 OR condition2 THEN result2
    ...
    ELSE result3
END
```
Quick Format:
```
CASE country
    WHEN 'France' THEN 'FR'
    WHEN 'India' THEN 'IN'
    WHEN 'Italy' THEN 'IT'
    ELSE 'n/a'
END
```