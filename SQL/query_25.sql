-- Query 25: List all events that currently have no sessions scheduled under them.

SELECT e.event_id,
       e.title
FROM events e
LEFT JOIN sessions s ON s.event_id = e.event_id
GROUP BY e.event_id, e.title
HAVING COUNT(s.session_id) = 0;
