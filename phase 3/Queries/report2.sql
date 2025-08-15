-- CPRG250 PROJECT 2 --
-- PHASE THREE: SQL QUERIES AND REPORTING
-- Author: Dominique Anne Lee
-- CUSTOMER RENTAL HISTORY
-- This report lists each customer's rentals, showing movie title and rental dates.

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    m.title AS movie_title,
    TO_CHAR(r.rental_date, 'YYYY-MM-DD') AS rental_date
FROM
    customer c
JOIN
    rental r ON c.customer_id = r.customer_id
JOIN
    movie m ON r.movie_id = m.movie_id
ORDER BY
    customer_name, rental_date DESC;