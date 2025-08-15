-- CPRG250 PROJECT 2 --
-- PHASE THREE: SQL QUERIES AND REPORTING
-- Author: Dominique Anne Lee
-- TOP 5 MOST RENTED MOVIES
-- This report shows the movies that have been rented most frequently, limited to the top 5.

SELECT
    m.title,
    COUNT(r.rental_id) AS total_rentals
FROM
    movie m
JOIN
    rental r ON m.movie_id = r.movie_id
GROUP BY
    m.title
ORDER BY
    total_rentals DESC
FETCH FIRST 5 ROWS ONLY;