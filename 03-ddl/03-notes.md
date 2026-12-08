# Data Definition Language (DDL) | CAD

## CREATE

```
CREATE TABLE table_name(
    column_name column_type extravars
)
```

Sample table creation
```
CREATE TABLE persons(
    id INT NOT NULL,
    person_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    phone VARCHAR(15) NOT NULL,
    CONSTRAINT pk_persons PRIMARY KEY (id)
)
```

## ALTER
Note: New columns are appended at the end of table by default
```
ALTER TABLE table_name
ADD table_name column_type
```

Add column
```
ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL
```
Drop column
```
ALTER TABLE persons
DROP COLUMN email
```

## DROP
```
DROP TABLE table_name
```
