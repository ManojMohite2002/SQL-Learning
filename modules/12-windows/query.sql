SELECT id, SUM(amount) OVER (
    ORDER BY ordered_on, id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS running_total
FROM orders WHERE status = 'confirmed'
ORDER BY ordered_on, id;
