-- Query 07: List all users who gave feedback with a rating less than 3, along with their comments and associated event names.

SELECT u.user_id,
       u.full_name,
       e.event_id,
       e.title AS event_name,
       f.rating,
       f.comments,
       f.feedback_date
FROM feedback f
JOIN users u ON u.user_id = f.user_id
JOIN events e ON e.event_id = f.event_id
WHERE f.rating < 3;
