SELECT e.name, COALESCE(SUM(o.amount), 0) AS booked
FROM employees AS e LEFT JOIN customers AS c ON c.rep_id = e.id
LEFT JOIN orders AS o ON o.customer_id = c.id AND o.status = 'confirmed'
GROUP BY e.id, e.name ORDER BY booked DESC, e.id;
