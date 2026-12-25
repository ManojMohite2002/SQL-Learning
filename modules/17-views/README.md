[Guide](../../GUIDE.md)

# Views and access paths

List confirmed orders for the first customer.

<details><summary>Compare your answer</summary>

```sql
SELECT id FROM confirmed_orders WHERE customer_id=1 ORDER BY id;
```

A view names a query. Inspect EXPLAIN QUERY PLAN on this statement and look for orders_customer. The planner may prefer scanning tiny tables.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
