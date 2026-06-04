-- Query 24: Compute the average duration (in minutes) of sessions in each event.

SELECT e.event_id,
       e.title,
       AVG(TIMESTAMPDIFF(MINUTE, s.start_time, s.end_time)) AS avg_duration_minutes
FROM events e
JOIN sessions s ON s.event_id = e.event_id
GROUP BY e.event_id, e.title;
