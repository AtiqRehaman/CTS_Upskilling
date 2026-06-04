-- Query 12: List the event(s) with the highest number of sessions.

SELECT t.event_id,
       t.title,
       t.session_count
FROM (
    SELECT e.event_id,
           e.title,
           COUNT(s.session_id) AS session_count
    FROM events e
    JOIN sessions s ON s.event_id = e.event_id
    GROUP BY e.event_id, e.title
) AS t
WHERE t.session_count = (
    SELECT MAX(sub.session_count)
    FROM (
        SELECT COUNT(*) AS session_count
        FROM sessions
        GROUP BY event_id
    ) AS sub
);
