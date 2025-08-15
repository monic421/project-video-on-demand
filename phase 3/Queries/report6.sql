-- CPRG250 PROJECT 2 --
-- PHASE THREE: SQL QUERIES AND REPORTING
-- Author: Dominique Anne Lee
-- CUSTOMERS WHO RENTED 'THE MATRIX'
-- This report retrieves the names of all customers who have rented a specific movie using a subquery.

SELECT
    first_name,
    last_name
FROM
    customer
WHERE
    customer_id IN (
        SELECT
            r.customer_id
        FROM
            rental r
        JOIN
            movie m ON r.movie_id = m.movie_id
        WHERE
            m.title = 'The Matrix'
    );