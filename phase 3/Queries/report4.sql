-- CPRG250 PROJECT 2 --
-- PHASE THREE: SQL QUERIES AND REPORTING
-- Author: Dominique Anne Lee
-- MOVIES WITH MULTIPLE ADVISORIES
-- This report lists movies that have been assigned more than one advisory (e.g., violence and coarse language).

SELECT
    m.title,
    COUNT(ma.advisory_id) AS advisory_count
FROM
    movie m
JOIN
    movie_advisory ma ON m.movie_id = ma.movie_id
GROUP BY
    m.title
HAVING
    COUNT(ma.advisory_id) > 1;