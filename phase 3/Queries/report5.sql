-- CPRG250 PROJECT 2 --
-- PHASE THREE: SQL QUERIES AND REPORTING
-- Author: Dominique Anne Lee
-- CUSTOMER RENTAL RANKING
-- This report ranks customers by their total number of rentals using an OLAP function.

SELECT
    customer_name,
    total_rentals,
    RANK() OVER (ORDER BY total_rentals DESC) AS rental_rank
FROM (
    SELECT
        c.first_name || ' ' || c.last_name AS customer_name,
        COUNT(r.rental_id) AS total_rentals
    FROM
        customer c
    JOIN
        rental r ON c.customer_id = r.customer_id
    GROUP BY
        c.first_name, c.last_name
) AS rental_counts;