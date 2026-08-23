-- Homework: SQL Query Practice
-- Total: 5 questions


-- Question 1
-- Display all unique rental_duration values that exist in the film table.
SELECT DISTINCT rental_duration
FROM film;


-- Question 2
-- Display title and length of all films having length between 60 and 100.
SELECT title, length
FROM film
WHERE length BETWEEN 60 AND 100;


-- Question 3
-- Show cities that start with 'G' or contain 'Z' in the city table.
SELECT city
FROM city
WHERE city LIKE 'G%'
   OR city LIKE '%Z%';


-- Question 4
-- Retrieve actor ID, first name, and last name for actors
-- whose last name is 'Williams' or 'Davis'.
SELECT actor_id, first_name, last_name
FROM actor
WHERE last_name IN ('Williams', 'Davis');


-- Question 5
-- Display all film information ordered by rental_rate descending
-- and show only the first 15 rows.
SELECT *
FROM film
ORDER BY rental_rate DESC
LIMIT 15;
