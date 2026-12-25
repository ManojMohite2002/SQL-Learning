[Guide](../../GUIDE.md)

# Vendor spending

Summarize vendor bills before payments.

<details><summary>Compare your answer</summary>

```sql
SELECT partner, SUM(amount) FROM bills WHERE kind='AP' GROUP BY partner ORDER BY partner;
```

Billed amounts and amounts paid answer different questions.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
