-- Query 10: Identify events that had registrations but received no feedback at all.

SELECT e.event_id,
       e.title
FROM events e
WHERE EXISTS (
    SELECT 1
    FROM registrations r
    WHERE r.event_id = e.event_id
)
AND NOT EXISTS (
    SELECT 1
    FROM feedback f
    WHERE f.event_id = e.event_id
);
