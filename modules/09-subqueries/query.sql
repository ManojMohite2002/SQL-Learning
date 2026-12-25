SELECT id, amount FROM orders WHERE status = 'confirmed'
  AND amount > (SELECT AVG(amount) FROM orders WHERE status = 'confirmed')
ORDER BY amount DESC;
