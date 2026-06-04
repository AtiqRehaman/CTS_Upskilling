-- Query 09: For each event organizer, show the number of events created and their current status counts.

SELECT u.user_id AS organizer_id,
       u.full_name AS organizer_name,
       SUM(e.status = 'upcoming') AS upcoming_count,
       SUM(e.status = 'completed') AS completed_count,
       SUM(e.status = 'cancelled') AS cancelled_count,
       COUNT(e.event_id) AS total_events
FROM users u
LEFT JOIN events e ON e.organizer_id = u.user_id
GROUP BY u.user_id, u.full_name;
