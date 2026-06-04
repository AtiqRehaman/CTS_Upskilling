-- Query 04: Count how many sessions are scheduled between 10 AM to 12 PM for each event.

SELECT e.event_id,
       e.title,
       COUNT(s.session_id) AS session_count
FROM events e
JOIN sessions s ON s.event_id = e.event_id
WHERE TIME(s.start_time) >= '10:00:00'
  AND TIME(s.start_time) < '12:00:00'
GROUP BY e.event_id, e.title;
