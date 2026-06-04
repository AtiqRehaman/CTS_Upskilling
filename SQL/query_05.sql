-- Query 05: List the top 5 cities with the highest number of distinct user registrations.

SELECT u.city,
       COUNT(DISTINCT r.user_id) AS distinct_user_registrations
FROM registrations r
JOIN users u ON u.user_id = r.user_id
GROUP BY u.city
ORDER BY distinct_user_registrations DESC
LIMIT 5;
