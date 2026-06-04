-- Query 21: List top 5 users who have submitted the most feedback entries.

SELECT u.user_id,
       u.full_name,
       COUNT(f.feedback_id) AS feedback_count
FROM users u
JOIN feedback f ON f.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY feedback_count DESC
LIMIT 5;
