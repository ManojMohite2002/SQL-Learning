[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Aggregate functions

What is the value of confirmed orders?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT COUNT(*) AS orders, SUM(amount) AS booked, AVG(amount) AS mean_amount
FROM orders WHERE status = 'confirmed';
```

```text
5  |  4000  |  800
```

COUNT counts the five selected rows. AVG divides the total of 4000 by five.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

What would SUM return for a filter matching no rows?

<details>
<summary>Answer</summary>

NULL. Use COALESCE if the report requires zero.

</details>

[← Previous](../03-distinct/README.md) · [Next →](../05-group-by/README.md)
