-- CPRG250 PROJECT 2 --
-- PHASE THREE: SQL QUERIES AND REPORTING
-- Author: Dominique Anne Lee
-- AVERAGE RENTAL PRICE BY MOVIE RATING
-- This report calculates the average price customers pay for movies, grouped by the movie's official rating.

SELECT
    m.rating,
    AVG(r.price_paid) AS average_price
FROM
    movie m
JOIN
    rental r ON m.movie_id = r.movie_id
GROUP BY
    m.rating
ORDER BY
    m.rating;