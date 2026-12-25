[Guide](../../GUIDE.md)

# Period revenue

Spread a prepaid 1200 INR service evenly over three months.

<details><summary>Compare your answer</summary>

```sql
WITH periods(m) AS (VALUES ('2026-01'), ('2026-02'), ('2026-03')) SELECT m,1200/3 FROM periods ORDER BY m;
```

This illustrative straight-line allocation assumes equal service periods. Bookings alone do not establish earned revenue.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
