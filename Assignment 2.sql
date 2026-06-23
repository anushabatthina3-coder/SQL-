1.Identify if there are duplicates in Customer table(Without using customer_id)
SELECT first_name, last_name, email, COUNT(*) AS duplicate_count FROM customer
GROUP BY first_name,last_name,email
HAVING COUNT(*) > 1;

2.Count Letter 'a' in Film Descriptions
SELECT SUM(LENGTH(description)
- LENGTH(REPLACE(description,'a',''))
) AS total_a_count FROM film;

3.Count Each Vowel in Film Descriptions
SELECT
SUM(LENGTH(description)-LENGTH(REPLACE(description,'a',''))) AS a_count,
SUM(LENGTH(description)-LENGTH(REPLACE(description,'e',''))) AS e_count,
SUM(LENGTH(description)-LENGTH(REPLACE(description,'i',''))) AS i_count,
SUM(LENGTH(description)-LENGTH(REPLACE(description,'o',''))) AS o_count,
SUM(LENGTH(description)-LENGTH(REPLACE(description,'u',''))) AS u_count
FROM film;

4. Month Wise Payments
SELECT customer_id, MONTH(payment_date) AS month_number,
SUM(amount) AS total_payment FROM payment
GROUP BY customer_id, MONTH(payment_date);

 Year Wise Payments
SELECT customer_id, YEAR(payment_date) AS year_number,
SUM(amount) AS total_payment FROM payment
GROUP BY customer_id, YEAR(payment_date);

Week Wise Payments
SELECT customer_id, WEEK(payment_date) AS week_number,
SUM(amount) AS total_payment FROM payment
GROUP BY customer_id, WEEK(payment_date);

5.Check if a given year is leap year or not
SELECT IF(YEAR('2024-01-01') % 4 = 0,
'Leap Year', 'Not Leap Year') AS result;

6.Display number of days remaining in current year from today
SELECT DATEDIFF('2025-12-31',CURDATE())
AS remaining_days;

7.Display quarter number for payment dates
SELECT payment_id, payment_date,
QUARTER(payment_date) AS quarter_number FROM payment;

8.Display age in years, months, days
SELECT
TIMESTAMPDIFF(YEAR,'2003-01-15',CURDATE()) AS years,
TIMESTAMPDIFF(MONTH,'2003-01-15',CURDATE()) % 12 AS months;
