WITH receipts AS (
    SELECT order_id, SUM(amount) AS received FROM payments GROUP BY order_id
)
SELECT SUM(o.amount) AS booked, SUM(COALESCE(r.received, 0)) AS received,
       SUM(o.amount - COALESCE(r.received, 0)) AS outstanding
FROM orders AS o LEFT JOIN receipts AS r ON r.order_id = o.id
WHERE o.status = 'confirmed';
