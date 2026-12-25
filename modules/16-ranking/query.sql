SELECT id, DENSE_RANK() OVER (PARTITION BY customer_id ORDER BY amount DESC) AS r FROM orders WHERE status='confirmed' ORDER BY id;
