[Guide](../../GUIDE.md)

# Ranking within groups

Rank confirmed orders by value within each customer.

<details><summary>Compare your answer</summary>

```sql
SELECT id, DENSE_RANK() OVER (PARTITION BY customer_id ORDER BY amount DESC) AS r FROM orders WHERE status='confirmed' ORDER BY id;
```

Dense ranks share a position for ties. Compare with ROW_NUMBER using a deterministic secondary key.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
