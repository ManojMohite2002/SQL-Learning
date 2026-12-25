SELECT customer_id, COUNT(*) AS purchases, SUM(amount) AS booked
FROM orders WHERE status = 'confirmed'
GROUP BY customer_id HAVING COUNT(*) > 1
ORDER BY customer_id;
