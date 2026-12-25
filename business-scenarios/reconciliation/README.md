[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Order reconciliation

Show confirmed order value, money received and unpaid balance. Include split receipts and unpaid orders.

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
WITH receipts AS (
    SELECT order_id, SUM(amount) AS received FROM payments GROUP BY order_id
)
SELECT SUM(o.amount) AS booked, SUM(COALESCE(r.received, 0)) AS received,
       SUM(o.amount - COALESCE(r.received, 0)) AS outstanding
FROM orders AS o LEFT JOIN receipts AS r ON r.order_id = o.id
WHERE o.status = 'confirmed';
```

```text
4000  |  3300  |  700
```

A direct join to payments would count order 101 twice. The receipt totals ensure one row per order. This simplified model assumes no overpayments.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

[More practice](../../exercises/README.md)
