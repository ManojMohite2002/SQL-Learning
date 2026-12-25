[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Filtering a period

Which confirmed orders landed in February?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT id, amount FROM orders
WHERE status = 'confirmed'
  AND ordered_on >= '2026-02-01' AND ordered_on < '2026-03-01'
ORDER BY id;
```

```text
103  |  600
105  |  1000
106  |  400
```

The half-open date interval includes every February date. The status filter removes order 104.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Remove only the status condition. How much does the total increase?

<details>
<summary>Answer</summary>

By 500 INR.

</details>

[← Previous](../01-select/README.md) · [Next →](../03-distinct/README.md)
