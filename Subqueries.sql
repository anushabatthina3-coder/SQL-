--RAND() 
The RAND() function generates random values.
Example
SELECT * FROM actor
ORDER BY RAND()
LIMIT 5;
===============================================================================
POWER() 
The POWER() function raises a number to a power.
SELECT actor_id,
POWER(actor_id,2) AS square_value FROM actor;
===================================================================================
MOD() 
The MOD() function returns remainder after division.
SELECT actor_id,
MOD(actor_id,2) AS remainder FROM actor;
===========================================================================================
CEIL()
The CEIL() function rounds values upward.
SELECT payment_id, amount, CEIL(amount) AS rounded_amount
FROM payment;

===================================================================================================
ROUND() 
The ROUND() function rounds decimal values.

SELECT payment_id, amount, ROUND(amount,1) AS rounded_value
FROM payment;

================================================================================================================
DATEDIFF() 
The DATEDIFF() function returns difference between dates.

 SELECT rental_id, rental_date, return_date,
DATEDIFF(return_date,rental_date) AS total_days
FROM rental;
======================================================================================================================
DATETIME 
DATETIME stores date and time.

SELECT rental_id, rental_date
FROM rental;
============================================================================================================

YEARWEEK() 
The YEARWEEK() function returns year and week number.

SELECT rental_id, rental_date,
YEARWEEK(rental_date) AS year_week
FROM rental;
=================================================================================================================
MAX() 
The MAX() function returns highest value.

SELECT MAX(amount) AS highest_payment
FROM payment;
====================================================================================================================
INTERVAL 
INTERVAL is used to add/subtract time from dates.

SELECT rental_date, DATE_ADD(rental_date, INTERVAL 7 DAY) AS due_date
FROM rental;
=========================================================================================================================
SUBQUERIES
A subquery is a query written inside another SQL query.

It is also called: Inner Query

Subqueries are used to:
filter data
compare values
get results from another query

Basic Syntax
SELECT column_name
FROM table_name
WHERE column_name operator
(
    SELECT column_name
    FROM table_name
);
Simple Subquery Example
Example
SELECT * FROM customer
WHERE customer_id =
(
    SELECT customer_id FROM payment
    WHERE amount = 0.99
    LIMIT 1
);
=========================================================================================================================
SELECT SUBQUERY

A subquery written inside the SELECT statement is called a Select Subquery.
It returns a single value as a column in the output.

Syntax
SELECT column_name,
(
    SELECT aggregate_function(column_name)
    FROM table_name
) AS alias_name
FROM table_name;
Example
=========================================================================================================
DERIVED SUBQUERY
A subquery used inside the FROM clause is called a Derived Subquery.
It acts like a temporary table.

Syntax
SELECT * FROM
(
    SELECT column_name FROM table_name
) AS alias_name;
Example
SELECT * FROM
(
    SELECT customer_id,
    SUM(amount) AS total_payment
    FROM payment
    GROUP BY customer_id
) AS payment_summary;

==================================================================================================================
CORRELATED SUBQUERY
A correlated subquery depends on the outer query values.
The inner query executes once for every row of outer query.

Syntax
SELECT column_name
FROM table1 t1
WHERE condition operator
(
    SELECT aggregate_function(column_name)
    FROM table2 t2
    WHERE t1.column_name = t2.column_name
);
Example
SELECT customer_id, amount FROM payment p1
WHERE amount >
(
    SELECT AVG(amount)
    FROM payment p2
    WHERE p1.customer_id = p2.customer_id
);
========================================================================================================================================