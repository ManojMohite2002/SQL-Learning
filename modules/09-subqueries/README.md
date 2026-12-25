[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Scalar subqueries

Which orders exceed the confirmed average?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT id, amount FROM orders WHERE status = 'confirmed'
  AND amount > (SELECT AVG(amount) FROM orders WHERE status = 'confirmed')
ORDER BY amount DESC;
```

```text
101  |  1200
105  |  1000
```

The inner query produces one threshold of 800. The outer comparison excludes values equal to it.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Change > to >=. Which order appears?

<details>
<summary>Answer</summary>

Order 102.

</details>

[← Previous](../08-self-join/README.md) · [Next →](../10-correlated/README.md)
