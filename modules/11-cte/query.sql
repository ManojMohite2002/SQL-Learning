WITH paid AS (
    SELECT order_id, SUM(amount) AS received
    FROM payments GROUP BY order_id
)
SELECT o.id, o.amount - COALESCE(p.received, 0) AS outstanding
FROM orders AS o LEFT JOIN paid AS p ON o.id = p.order_id
WHERE o.status = 'confirmed' AND o.amount > COALESCE(p.received, 0)
ORDER BY o.id;
