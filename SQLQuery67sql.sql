--DISTINCT
DISTINCT is used to remove duplicate values from the result.
-It shows only unique values.
-Sometimes a column contains repeated values.
--Example
SELECT role FROM users;

SELECT DISTINCT role
FROM users;
---------------------------------------------------------------------------------------------------------------------------------
--where Condition
The WHERE condition is used to filter records (rows) from a table.
--Syntax
SELECT column_name
FROM table_name
WHERE condition;
--Example
select * from users where user_id =1;

--Specific columns
SELECT * FROM customers WHERE city = 'Hyderabad';
------------------------------------------------------------------------------------------------------------

--Count and distinct
COUNT + DISTINCT Together

To count only UNIQUE values.
SELECT COUNT(DISTINCT role) FROM users;

--Filtering with where
Showing only required rows from a table
-WHERE condition to filter data.
--Example
SELECT * FROM users WHERE user_id = 1;

--Sorting 
Sorting means: Arranging data in a specific order
We use sorting to display records:
-Ascending order
-Descending order
----Syntax of sorting
SELECT column_name FROM table_name
ORDER BY column_name;

--Example
-Ascending Order (ASC) Default sorting order. Smallest → Largest(A → Z)
SELECT * FROM projects
ORDER BY budget ASC;
INSERT INTO projects(project_id, project_name, domain, budget)
VALUES(101, 'AI Chatbot', 'NLP', 50000),
(102, 'Fraud Detection', 'Machine Learning', 75000),
(103, 'Recommendation System', 'Deep Learning', 90000),
(104, 'Image Classifier', 'Computer Vision', 65000);

- Descending order  Highest Budget First
SELECT * FROM projects 
ORDER BY budget DESC;
------------------------------------------------------------------------------------------------------------------------------------------
--AND Operator
AND is used when ALL conditions must be true.
AND when multiple conditions need to match together.
--Syntax
SELECT * FROM table_name
WHERE condition1 AND condition2;
SELECT * FROM projects
WHERE budget > 50000                      # Condition -1 
AND domain = 'Machine Learning';           and #Condition 2

--OR Operator
OR is used when ANY one condition can be true.
--Syntax
SELECT * FROM table_name
WHERE condition1 OR condition2;

--Example
SELECT * FROM users
WHERE role = 'ML Engineer'
OR role = 'AI Researcher';

--NOT Operator
NOT is used to exclude matching rows.
--Syntax
SELECT * FROM table_name
WHERE NOT condition;

--Example
SELECT *
FROM users
WHERE NOT role = 'Data Analyst';

--IN Operator
IN is used to match multiple values in a list.
-Instead of writing many OR conditions.
--Syntax
SELECT *
FROM table_name
WHERE column_name IN (value1, value2);

--Example
SELECT *
FROM customers
WHERE city IN ('Hyderabad', 'Mumbai');

INSERT INTO customers (customer_id, customer_name, email, phone_number, city)
VALUES(101, 'Rahul', 'rahul@gmail.com', '9876543210', 'Hyderabad'),
(102, 'Sneha', 'sneha@gmail.com', '9123456780', 'Bangalore'),
(103, 'Arjun', 'arjun@gmail.com', '9012345678', 'Chennai'),
(104, 'Priya', 'priya@gmail.com', '9988776655', 'Mumbai');

--NOT IN Operator
NOT IN excludes multiple values.
--Syntax
SELECT * FROM table_name
WHERE column_name NOT IN (value1, value2);

--Example
SELECT * FROM customers
WHERE city NOT IN ('Hyderabad', 'Mumbai');

--LIKE Operator
LIKE is used for pattern matching.
--Syntax
SELECT * FROM table_name
WHERE column_name LIKE pattern;

--Example
1.Starts With H
SELECT * FROM users WHERE full_name LIKE 'H%';

2.Ends With a
SELECT * FROM users
WHERE full_name LIKE '%a';

3.Contains ri
SELECT * from users where full_name LIKE '%ri%';


--NULL Value
NULL means: No value / Unknown value
--syntax is null,
SELECT * FROM users
WHERE phone_number IS NULL;

--syntax is not null
SELECT * FROM users
WHERE phone_number IS NOT NULL;


--BETWEEN Operator
BETWEEN is used to filter values within a range.
--Syntax
SELECT * FROM table_name
WHERE column_name BETWEEN value1 AND value2;
Example
SELECT * FROM projects
WHERE budget BETWEEN 50000 AND 80000;
===============================================================================================================================================

--Aggregate Functions in SQL
AAggregate functions perform calculations on multiple rows and return a single value.
--Common Aggregate Functions
COUNT()	Counts rows
SUM()	Adds values
AVG()	Finds average
MAX()	Largest value
MIN()	Smallest value

--Count()
Counts total rows.
--Syntax
SELECT COUNT(column_name)
FROM table_name;

--Example
SELECT COUNT(*) FROM customers;

--sum() Adds numeric values.
--Syntax
SELECT SUM(column_name)
FROM table_name;

--Example
SELECT SUM(budget) FROM projects;

--AVG()  Finds average value.
--SYNTAX
SELECT AVG(column_name)
FROM table_name;
--Example
SELECT AVG(budget)
FROM projects;

--MIN()  Finds smallest value.
--syntax
SELECT MIN(column_name)
FROM table_name;

--Example
SELECT MIN(budget)
FROM projects;

---------------------------------------------------------------------------------------------------------------------
--GROUP BY
GROUP BY groups rows having same values into categories/groups.
Usually used with aggregate functions.

--COUNT with GROUP BY
SELECT domain, COUNT(*) AS total_projects FROM projects
GROUP BY domain;

--AVG with GROUP BY
SELECT domain, AVG(budget) AS average_budget FROM projects
GROUP BY domain;

--Having
HAVING filters grouped data.
--HAVING COUNT
SELECT domain, COUNT(*) AS total_projects FROM projects
GROUP BY domain
HAVING COUNT(*) > 1;

--HAVING AVG
SELECT domain, AVG(budget) AS avg_budget FROM projects
GROUP BY domain
HAVING AVG(budget) > 60000;

----------------------------------------------------------------------------------------------------------------------------------------------
--ORDER BY 
ORDER BY is used to sort data in ascending or descending order.
--Syntax
SELECT * FROM projects
ORDER BY budget ASC;

--LIMIT

LIMIT is used to restrict the number of rows returned.
Used to:
-Show top 5 rows
-Show first 10 records
-Pagination
-Analytics reports

--Syntax
SELECT column_name
FROM table_name
LIMIT number;

--Example
SELECT * FROM projects
LIMIT 2;


ORDER BY + LIMIT Together
Most commonly used together.
-Top highest values
-Top lowest values
-Top 5 salaries
-Top 10 projects

--Syntax
SELECT * FROM table_name
ORDER BY column_name DESC
LIMIT number;

--Example
SELECT * FROM projects
ORDER BY budget DESC
LIMIT 2;

===============================================================================================================================================

--String Functions
String functions are built-in SQL functions used to manipulate text/string data.
Common String Functions
1.UPPER()	Convert to uppercase
--Syntax
SELECT UPPER(column_name) FROM table_name;
--Example
SELECT UPPER(full_name) FROM users;

2.LOWER()	Convert to lowercase
--Syntax
SELECT LOWER(column_name) FROM table_name;
--Example
SELECT LOWER(full_name) FROM users;

3.LENGTH()	Count characters
--Syntax
SELECT LOWER(column_name) FROM table_name;
--Example
SELECT LOWER(full_name) FROM users;

4.CONCAT()	Join strings
--Syntax
SELECT LENGTH(column_name) FROM table_name;
--Example
SELECT LENGTH(full_name) FROM users;

5.SUBSTRING()	Extract text
Extracts part of a string.
--Syntax
SELECT SUBSTRING(column_name, start, length)
FROM table_name;
--Example
SELECT SUBSTRING(full_name, 1, 3)
FROM users;

6.TRIM()	Remove spaces
Removes extra spaces.
--Syntax
SELECT TRIM(string);
--Example
SELECT TRIM('   Hari   ');

7.REPLACE()	Replace text
Replaces text inside string.
--Syntax
SELECT REPLACE(string, old_text, new_text);
--Example
SELECT REPLACE('AI Engineer', 'AI', 'ML');

8.LEFT()	Left characters
Returns left-side characters.
--Syntax
SELECT LEFT(column_name, number);
--Example
SELECT LEFT(full_name, 2)
FROM users;

9.RIGHT()	Right characters
Returns right-side characters.
--Syntax
SELECT RIGHT(column_name, number)
FROM table_name;
--Example
SELECT RIGHT(full_name, 2)
FROM users;
============================================================================================================

A word has 3 consecutive vowels when three vowels come continuously together without any consonant in between.

Vowels are:

a, e, i, o, u
Examples of 3 Consecutive Vowels
Word	Consecutive Vowels
Beautiful	eau
Queueing	ueuei
Sequoia	uoi
Curious	iou
SQL Example — Find 3 Consecutive Vowels Using LIKE

Suppose you have a table:

CREATE TABLE words (
    word_name VARCHAR(100));
 INSERT INTO words
VALUES
('Beautiful'),
('Queueing'),
('Sky'),
('Apple'),
('Sequoia');
Query to Find 3 Consecutive Vowels
SELECT *
FROM words
WHERE word_name LIKE '%[aeiou][aeiou][aeiou]%';
=======================================================================================================================================