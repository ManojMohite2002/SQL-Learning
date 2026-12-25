[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Monthly bookings

Compare January and February. Count confirmed orders and total their value by month.

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT substr(ordered_on, 1, 7) AS month, COUNT(*) AS orders, SUM(amount) AS booked
FROM orders WHERE status = 'confirmed'
GROUP BY substr(ordered_on, 1, 7) ORDER BY month;
```

```text
2026-01  |  2  |  2000
2026-02  |  3  |  2000
```

The same booked amount came from more orders in February. The average confirmed order was smaller.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

[More practice](../../exercises/README.md)
