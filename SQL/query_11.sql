-- Query 11: Find the number of users who registered each day in the last 7 days.

SELECT r.registration_date,
       COUNT(DISTINCT r.user_id) AS user_count
FROM registrations r
WHERE r.registration_date >= CURDATE() - INTERVAL 6 DAY
GROUP BY r.registration_date
ORDER BY r.registration_date;
