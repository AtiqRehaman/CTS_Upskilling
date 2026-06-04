-- Query 16: Find users who created an account in the last 30 days but haven’t registered for any events.

SELECT u.user_id,
       u.full_name,
       u.email,
       u.registration_date
FROM users u
WHERE u.registration_date >= CURDATE() - INTERVAL 30 DAY
  AND NOT EXISTS (
    SELECT 1
    FROM registrations r
    WHERE r.user_id = u.user_id
);
