-- Query 22: Detect if a user has been registered more than once for the same event.

SELECT r.user_id,
       u.full_name,
       r.event_id,
       e.title,
       COUNT(*) AS registration_count
FROM registrations r
JOIN users u ON u.user_id = r.user_id
JOIN events e ON e.event_id = r.event_id
GROUP BY r.user_id, u.full_name, r.event_id, e.title
HAVING COUNT(*) > 1;
