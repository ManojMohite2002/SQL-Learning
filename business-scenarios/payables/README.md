[Guide](../../GUIDE.md)

# Payables ageing

Find unpaid vendor balances past due.

<details><summary>Compare your answer</summary>

```sql
SELECT partner, SUM(amount-paid) FROM bills WHERE kind='AP' AND due<'2026-03-01' GROUP BY partner HAVING SUM(amount-paid)>0 ORDER BY partner;
```

Subtract payments before grouping by vendor.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
