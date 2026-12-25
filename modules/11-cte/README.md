[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Common table expressions

Which orders still have an unpaid balance?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
WITH paid AS (
    SELECT order_id, SUM(amount) AS received
    FROM payments GROUP BY order_id
)
SELECT o.id, o.amount - COALESCE(p.received, 0) AS outstanding
FROM orders AS o LEFT JOIN paid AS p ON o.id = p.order_id
WHERE o.status = 'confirmed' AND o.amount > COALESCE(p.received, 0)
ORDER BY o.id;
```

```text
102  |  300
106  |  400
```

Summarize payments before joining. Order 101 has two receipts. Order 106 has none, so COALESCE supplies zero.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

What would an inner join hide?

<details>
<summary>Answer</summary>

The 400 INR owed on order 106.

</details>

[← Previous](../10-correlated/README.md) · [Next →](../12-windows/README.md)
