INDEXES
An Index is a database object used to:
speed up data retrieval/searching operations.
Indexes help database find data faster instead of scanning entire table.
Real-Time Example

Suppose:customer table has 10 lakh rows

Query:
SELECT * FROM customer
WHERE email = 'john@gmail.com';

Without index:
database checks every row Slow ❌
With index:database directly finds matching row
-Fast
-Easy Understanding
-Without Index
-Full Table Scan
Database searches:
-row by row
-With Index
-Direct Search
Like:book index
Indexes improve:
-SELECT
-WHERE
-JOIN
-ORDER BY
-GROUP BY

Syntax
-----------
Create Index
CREATE INDEX index_name
ON table_name(column_name);
Example
CREATE INDEX idx_email
ON customer(email);

SELECT * FROM customer
WHERE email='MARY.SMITH@sakilacustomer.org';

-runs faster.
Indexes improve:
-reading/searching, But slightly slow, INSERT, UPDATE, DELETE
because index also updates.
===========================================================================================================
Types of Indexes
Clustered Index
Non-Clustered Index
1. CLUSTERED INDEX
A Clustered Index stores:
actual table data physically in sorted order.
Table rows themselves are arranged according to indexed column.
-Only ONE clustered index per table.
Because:table data can be physically sorted only one way.
 Example
Suppose customer table:
customer_id	first_name
1	John
2	Mary
3	Sam
If clustered index on:
customer_id DATA PHYSICALLY STORED AS
1-2-3sorted order.

Syntax
PRIMARY KEY automatically creates clustered index.
 Example
CREATE TABLE customer
(
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50)
);

PRIMARY KEY becomes clustered index.
 Clustered Index Works
SELECT * FROM customer
WHERE customer_id = 2;

Database directly goes to:
-sorted location
-Fast retrieval.

=============================================================================================================================================

NON-CLUSTERED INDEX
-----------------------
A Non-Clustered Index stores:separate index structure and points to actual table rows.
Data table itself:
-not physically sorted.
-Important Point
-Multiple non-clustered indexes allowed.
 Example
 -------
Suppose index on: email
Database creates separate structure like:
email	row address
a@gmail.com	row 10
b@gmail.com	row 25
Syntax
CREATE INDEX idx_email
ON customer(email);
 Example
CREATE INDEX idx_title
ON film(title);
Index stores:title, pointer to actual row
How Non-Clustered Index Works
Query:
SELECT * FROM film
WHERE title='ACADEMY DINOSAUR';

Database:searches index -gets row location -fetches actual data

=============================================================================================================================

Natural key and Surrogate key
------------------------------------
NATURAL KEY
A Natural Key is: a real-world meaningful column used uniquely to identify records.
It already exists naturally in business data.

Data	                               Natural Key
Employee	                           Aadhaar Number
Student	                                Hall Ticket Number
Customer	                            Email
Citizen	                                Passport Number
Example
Suppose: email
is unique for every customer.

Then: email can act as Natural Key
Example
CREATE TABLE customer_details
(
    email VARCHAR(100) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

email already has business meaning
------------------------------------------------------------------------------------------------------------------------

SURROGATE KEY
-------------
A Surrogate Key is: an artificial/system-generated unique key.

It has:no business meaning

Usually:auto increment number, generated id
Real-Time Examples
Data	                                      Surrogate Key
Employee Table	                              employee_id
Customer Table	                              customer_id
Orders	                                      order_id
Example
customer_id is surrogate key.
Because: it is generated only for identification
No business meaning.

Example
CREATE TABLE customer
(
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    email VARCHAR(100)
);

customer_id

is:Surrogate Key

because:generated automatically
only used for identification