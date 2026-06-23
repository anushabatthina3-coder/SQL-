
--Primary key
A Primary Key is a column that uniquely identifies each row in a table.
-Cannot contain NULL values
-Cannot contain duplicate values
-Only one primary key per table
Syntax
CREATE TABLE table_name
(
    column_name datatype PRIMARY KEY
);
Example
Actor Table
CREATE TABLE practice_actor
(
    actor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

select * from practice_actor;

actor_id uniquely identifies every actor.

========================================================================================================================================
--FOREIGN KEY
Definition

A Foreign Key is a column used to create relationship between two tables.

It references:

Primary Key of another table
Syntax
CREATE TABLE child_table
(
    column_name datatype,

    FOREIGN KEY(column_name)
    REFERENCES parent_table(primary_key_column)
);
 Example
Payment Table
CREATE TABLE payment
(
    payment_id INT PRIMARY KEY,
    customer_id INT,

    FOREIGN KEY(customer_id)
    REFERENCES customer(customer_id)
);
Explanation
customer_id in payment table
links to customer table.
======================================================================================================================
ONE-TO-ONE RELATIONSHIP
Definition

One row in Table A is related to only one row in Table B.

Syntax
CREATE TABLE passport
(
    passport_id INT PRIMARY KEY,
    person_id INT UNIQUE,

    FOREIGN KEY(person_id)
    REFERENCES person(person_id)
);
Explanation
UNIQUE ensures one person
gets only one passport.
CREATE TABLE customer_details
(
    detail_id INT PRIMARY KEY,
    customer_id INT UNIQUE,

    FOREIGN KEY(customer_id)
    REFERENCES customer(customer_id)
);
====================================================================================================
ONE-TO-MANY RELATIONSHIP
One row in parent table can have many rows in child table.
Example
Customer → Payment

One customer can make many payments.
Syntax
CREATE TABLE payment
(
    payment_id INT PRIMARY KEY,
    customer_id INT,

    FOREIGN KEY(customer_id)
    REFERENCES customer(customer_id)
);

SELECT c.customer_id,
c.first_name,
p.amount
FROM customer c
JOIN payment p
ON c.customer_id = p.customer_id;
============================================================================================================================
MANY-TO-MANY RELATIONSHIP
Many rows in Table A can relate to many rows in Table B.
SYNTAX
CREATE TABLE film_actor
(
    film_id INT,
    actor_id INT,

    FOREIGN KEY(film_id)
    REFERENCES film(film_id),

    FOREIGN KEY(actor_id)
    REFERENCES actor(actor_id)
);

film_actor acts as bridge table.
SELECT a.first_name,
a.last_name,
f.title
FROM actor a
JOIN film_actor fa
ON a.actor_id = fa.actor_id
JOIN film f
ON fa.film_id = f.film_id;

=================================================================================================================================================
--JOINS
1.INNER JOIN
Definition-An INNER JOIN returns only matching rows from both tables.
Syntax
SELECT columns
FROM table1
INNER JOIN table2
ON table1.column = table2.column;
 Example
SELECT c.first_name, c.last_name, p.amount FROM customer c
INNER JOIN payment p
ON c.customer_id = p.customer_id;

Returns customers who made payments. Only matching records displayed.
================================================================================================================
2.LEFT JOIN
A LEFT JOIN returns: all rows from left table matching rows from right table

If no match: NULL values returned
Syntax
SELECT columns
FROM table1
LEFT JOIN table2
ON table1.column = table2.column;
 Example
SELECT c.customer_id, c.first_name, p.amount FROM customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id;
Returns: all customers payment details if available
Customers without payments still appear.

=============================================================================================================================
3. Right join
A RIGHT JOIN returns: all rows from right table matching rows from left table
Syntax
SELECT columns
FROM table1
RIGHT JOIN table2
ON table1.column = table2.column;
Example
SELECT c.first_name, p.amount FROM customer c
RIGHT JOIN payment p
ON c.customer_id = p.customer_id;
Returns:all payment records matching customer details
============================================================================================================================================
4. FULL OUTER JOIN
A FULL OUTER JOIN returns: all matching rows
unmatched rows from both tables
Syntax
SELECT columns
FROM table1
FULL OUTER JOIN table2
ON table1.column = table2.column;
Example
SELECT c.customer_id, p.amount FROM customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id
UNION
SELECT c.customer_id,
p.amount
FROM customer c
RIGHT JOIN payment p
ON c.customer_id = p.customer_id;

=========================================================================================================================================
LEFT JOIN EXCLUDING INNER JOIN
Returns only unmatched rows from left table.
Syntax
SELECT columns
FROM table1
LEFT JOIN table2
ON table1.column = table2.column
WHERE table2.column IS NULL;
Example
SELECT c.customer_id, c.first_name FROM customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id
WHERE p.payment_id IS NULL;
Returns customers who never made payments.
========================================================================================================================
RIGHT JOIN EXCLUDING INNER JOIN
Returns only unmatched rows from right table.
Syntax
SELECT columns
FROM table1
RIGHT JOIN table2
ON table1.column = table2.column
WHERE table1.column IS NULL;
Sakila 
SELECT p.payment_id, p.amount FROM customer c
RIGHT JOIN payment p
ON c.customer_id = p.customer_id
WHERE c.customer_id IS NULL;

Returns payment records without matching customer.
=============================================================================================================================
FULL OUTER JOIN EXCLUDING INNER JOIN
Returns only unmatched rows from both tables.
Syntax
LEFT JOIN ... WHERE NULL
UNION
RIGHT JOIN ... WHERE NULL
Example
SELECT c.customer_id,
p.payment_id
FROM customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id
WHERE p.payment_id IS NULL

UNION

SELECT c.customer_id,
p.payment_id
FROM customer c
RIGHT JOIN payment p
ON c.customer_id = p.customer_id
WHERE c.customer_id IS NULL;
Returns:
unmatched customers
unmatched payments
Only non-matching rows.
=======================================================================================================================
CROSS JOIN
A CROSS JOIN returns: Cartesian Product
Every row from first table combines with every row from second table.
Syntax
SELECT columns
FROM table1
CROSS JOIN table2;
 Example
SELECT a.first_name,
f.title
FROM actor a
CROSS JOIN film f;
Explanation
Every actor combined with every film.
Huge number of rows generated.



