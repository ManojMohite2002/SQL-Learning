[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Sales by representative

Include every employee, even those without assigned customers. Rank by confirmed sales.

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT e.name, COALESCE(SUM(o.amount), 0) AS booked
FROM employees AS e LEFT JOIN customers AS c ON c.rep_id = e.id
LEFT JOIN orders AS o ON o.customer_id = c.id AND o.status = 'confirmed'
GROUP BY e.id, e.name ORDER BY booked DESC, e.id;
```

```text
Ravi  |  2200
Isha  |  1800
Mira  |  0
```

This measures direct sales credit. Mira does not inherit the totals of her team.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

[More practice](../../exercises/README.md)
