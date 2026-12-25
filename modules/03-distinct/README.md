[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Unique values

Which cities are represented?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT DISTINCT city FROM customers ORDER BY city;
```

```text
Delhi
Mumbai
Pune
```

DISTINCT applies to the entire selected row. Asha and Leela both live in Pune.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Add id to the projection. How many rows remain?

<details>
<summary>Answer</summary>

Four, because each ID is unique.

</details>

[← Previous](../02-where/README.md) · [Next →](../04-aggregates/README.md)
