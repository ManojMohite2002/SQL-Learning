[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Correlated subqueries

Which customers have never ordered?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT c.name FROM customers AS c
WHERE NOT EXISTS (SELECT 1 FROM orders AS o WHERE o.customer_id = c.id)
ORDER BY c.id;
```

```text
Kabir
```

The inner query references the current outer customer. A single match is enough to exclude that customer.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

What if you remove the correlation condition?

<details>
<summary>Answer</summary>

The orders table is nonempty, so no customer passes.

</details>

[← Previous](../09-subqueries/README.md) · [Next →](../11-cte/README.md)
