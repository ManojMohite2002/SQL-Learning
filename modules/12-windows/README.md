[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Window functions

How much has been booked after each confirmed order?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT id, SUM(amount) OVER (
    ORDER BY ordered_on, id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS running_total
FROM orders WHERE status = 'confirmed'
ORDER BY ordered_on, id;
```

```text
101  |  1200
102  |  2000
103  |  2600
105  |  3600
106  |  4000
```

The window keeps every row. The ID breaks the tie between two orders on February 10.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Add PARTITION BY customer_id before the window ORDER BY. What is the final value for Dev?

<details>
<summary>Answer</summary>

1800 INR across orders 102 and 105.

</details>

[← Previous](../11-cte/README.md) · [Business cases](../../exercises/README.md)
