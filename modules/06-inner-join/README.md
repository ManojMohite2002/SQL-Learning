[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Inner joins

Who placed each confirmed order?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT o.id, c.name FROM orders AS o
JOIN customers AS c ON c.id = o.customer_id
WHERE o.status = 'confirmed' ORDER BY o.id;
```

```text
101  |  Asha
102  |  Dev
103  |  Asha
105  |  Dev
106  |  Leela
```

Each order matches exactly one customer. The result has one row per confirmed order.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Why is Kabir absent?

<details>
<summary>Answer</summary>

There is no order for customer 4.

</details>

[← Previous](../05-group-by/README.md) · [Next →](../07-left-join/README.md)
