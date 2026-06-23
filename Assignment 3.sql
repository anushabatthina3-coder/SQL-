1.Customers Who Made More Than 5 Payments
SELECT customer_id, COUNT(*) AS total_payments from payment
GROUP BY customer_id
HAVING COUNT(*) > 5;

2.Actors Who Acted in More Than 10 Films
SELECT actor_id, COUNT(film_id) AS total_films from film_actor
GROUP BY actor_id
HAVING COUNT(film_id) > 10;

3.Customers Who Never Made Payment
SELECT c.customer_id, c.first_name from customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id
WHERE p.payment_id IS NULL;

4.List all films whose rental rate is higher than the average rental rate of all films
SELECT title, rental_rate FROM film
WHERE rental_rate >
(
SELECT AVG(rental_rate) from film);

5.Films Never Rented
SELECT f.title from film f
Left join inventory i
ON f.film_id = i.film_id
Left join rental r
ON i.inventory_id = r.inventory_id
WHERE r.rental_id is null;

6. Display the customers who rented films in the same month as customer with ID 5
SELECT DISTINCT customer_id from rental
WHERE MONTH(rental_date) IN
(
SELECT MONTH(rental_date) from rental
WHERE customer_id = 5
);

7.Find all staff members who handled a payment greater than the average payment amount
SELECT DISTINCT s.staff_id, s.first_name, s.last_name FROM staff s
JOIN payment p
ON s.staff_id = p.staff_id
WHERE p.amount >
(
SELECT AVG(amount) FROM payment);

8.Show the title and rental duration of films whose rental duration is greater than the average
SELECT title, rental_duration from film
WHERE rental_duration >
(
SELECT AVG(rental_duration) from film);

9.Find all customers who have the same address as customer with ID 1
SELECT customer_id, first_name, last_name FROM customer
WHERE address_id =
(
SELECT address_id FROM customer
WHERE customer_id = 1);

10.List all payments that are greater than the average of all payments
SELECT payment_id, customer_id, amount from payment
WHERE amount >
(
SELECT AVG(amount) from payment);