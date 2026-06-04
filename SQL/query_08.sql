-- Query 08: Display all upcoming events with the count of sessions scheduled for them.

SELECT e.event_id,
       e.title,
       e.start_date,
       e.end_date,
       COUNT(s.session_id) AS session_count
FROM events e
LEFT JOIN sessions s ON s.event_id = e.event_id
WHERE e.status = 'upcoming'
GROUP BY e.event_id, e.title, e.start_date, e.end_date;
