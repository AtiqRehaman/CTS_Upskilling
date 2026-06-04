-- Query 23: Show a month-wise registration count trend over the past 12 months.

SELECT YEAR(r.registration_date) AS reg_year,
       MONTH(r.registration_date) AS reg_month,
       COUNT(*) AS registration_count
FROM registrations r
WHERE r.registration_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY YEAR(r.registration_date), MONTH(r.registration_date)
ORDER BY reg_year, reg_month;
