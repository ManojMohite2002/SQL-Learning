SELECT COUNT(*) AS orders, SUM(amount) AS booked, AVG(amount) AS mean_amount
FROM orders WHERE status = 'confirmed';
