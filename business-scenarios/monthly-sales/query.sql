SELECT substr(ordered_on, 1, 7) AS month, COUNT(*) AS orders, SUM(amount) AS booked
FROM orders WHERE status = 'confirmed'
GROUP BY substr(ordered_on, 1, 7) ORDER BY month;
