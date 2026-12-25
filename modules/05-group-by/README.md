[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Grouping and HAVING

Which customers placed multiple confirmed orders?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT customer_id, COUNT(*) AS purchases, SUM(amount) AS booked
FROM orders WHERE status = 'confirmed'
GROUP BY customer_id HAVING COUNT(*) > 1
ORDER BY customer_id;
```

```text
1  |  2  |  1800
2  |  2  |  1800
```

WHERE removes cancelled orders before grouping. HAVING tests the number of rows in each group.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Which customer joins the result if cancellations count?

<details>
<summary>Answer</summary>

Customer 3, Leela.

</details>

[← Previous](../04-aggregates/README.md) · [Next →](../06-inner-join/README.md)
