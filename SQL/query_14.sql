-- Query 14: List top 3 events based on the total number of user registrations.

SELECT e.event_id,
       e.title,
       COUNT(r.registration_id) AS registration_count
FROM events e
LEFT JOIN registrations r ON r.event_id = e.event_id
GROUP BY e.event_id, e.title
ORDER BY registration_count DESC
LIMIT 3;
