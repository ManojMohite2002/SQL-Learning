[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Manager hierarchy

Who reports to whom?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT e.name, m.name AS manager FROM employees AS e
LEFT JOIN employees AS m ON m.id = e.manager_id ORDER BY e.id;
```

```text
Mira  |  NULL
Ravi  |  Mira
Isha  |  Mira
```

The same table plays two roles. A left join keeps the manager at the top of the hierarchy.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Change to an inner join. Who disappears?

<details>
<summary>Answer</summary>

Mira has no manager.

</details>

[← Previous](../07-left-join/README.md) · [Next →](../09-subqueries/README.md)
