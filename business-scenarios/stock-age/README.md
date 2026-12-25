[Guide](../../GUIDE.md)

# Inventory ageing

Calculate days held at March 1 for unsold lots.

<details><summary>Compare your answer</summary>

```sql
SELECT sku, CAST(julianday('2026-03-01')-julianday(received) AS INTEGER) FROM lots WHERE units>0 ORDER BY sku;
```

The report uses receipt date for each lot, without assuming a consumption policy.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
