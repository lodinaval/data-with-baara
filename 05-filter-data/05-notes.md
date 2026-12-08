# WHERE Operators
Used to filter data by iterating through each row.

## Comparison Operators
Uses comparison operators to compare two things \


| Symbol | Use |
| :--- | ---: |
| = | Checks if two values are equal |
| != | Checks if two values are not equal |
| > | Checks if value is greater than another value |
| >= | Checks if value is greater than or equal to another value |
| < | Checks if value is less than another value |
| <= | Checks if value is less than another value or equal to another value |

_Expression Operator Expression_\
_Column1 != Column2_\

```
UPPER(first_name) = 'JOHN'_
```

```
(SELECT AVG(sales) FROM orders) = 1000
```

## Logical Operators
Uses logical operators to compare two things
| Symbol | Use |
| :--- | ---: |
| AND | All conditions must be TRUE |
| OR | Atleast one condition must be TRUE |
| NOT | (Reverse) Excludes matching values |
```
SELECT * FROM customers WHERE score > 500 AND score IS NOT NULL
```

## Range Operator
Only one command __BETWEEN__. __Is inclusive__

| Symbol | Use |
| :--- | ---: |
| BETWEEN | Check if a value is within a range |

```
SELECT * FROM customers
WHERE score BETWEEN 100 AND 500
```
## Membership Operator
Checks if values exists in a list. Usually use this for multiple value conditions.

| Symbol | Use |
| :--- | ---: |
| IN | Checks if a value is in a list |
| NOT IN | Checks if a value is not in a list |

```
SELECT * FROM customers
WHERE country IN ('Germany', 'UK')
```

## Search Operator
Useful for comparing strings

| Symbol | Use |
| :--- | ---: |
| LIKE | Search for a pattern inside a text |
| % | Anything |
| _ | Exactly 1 char |

_Ex1. Search for names starting with M_:
```name LIKE 'M%'```

_Ex2. Search for names ends with M_:
```name LIKE '%M'```

_Ex3. Search for names ends with a at the start and end_:
```name LIKE 'a%a'```

_Ex4. Search for names that have a letter v_:
```name LIKE '%v%'```

_Ex5. Search for names that start with Ma_:
```name LIKE 'Ma%'```

_Ex6. Search for names are 5 characters long_:
```name LIKE '_____'```

_Ex7. Search for names are 5 characters long and starts with Ma:
```name LIKE 'Ma___'```

_Ex7. Search for names are 4 characters long and end with ma:
```name LIKE '__ma'```

![alt text](like-example.png)