SELECT c.name, COUNT(o.id) AS purchases FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.id AND o.status = 'confirmed'
GROUP BY c.id, c.name ORDER BY c.id;
