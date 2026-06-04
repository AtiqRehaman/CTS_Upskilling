-- Query 01: Show a list of all upcoming events a user is registered for in their city, sorted by date.
-- Set @user_id to the desired user id before running.

SELECT e.event_id,
       e.title,
       e.city,
       e.start_date,
       e.end_date,
       e.status
FROM events e
JOIN registrations r ON r.event_id = e.event_id
JOIN users u ON u.user_id = r.user_id
WHERE u.user_id = @user_id
  AND e.city = u.city
  AND e.status = 'upcoming'
ORDER BY e.start_date;
