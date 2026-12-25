SELECT id, amount FROM orders
WHERE status = 'confirmed'
  AND ordered_on >= '2026-02-01' AND ordered_on < '2026-03-01'
ORDER BY id;
