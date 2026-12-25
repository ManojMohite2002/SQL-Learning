[Guide](../../GUIDE.md)

# Receivables ageing

List overdue customer balances on March 1.

<details><summary>Compare your answer</summary>

```sql
SELECT ref, CAST(julianday('2026-03-01')-julianday(due) AS INTEGER), amount-paid FROM bills WHERE kind='AR' AND due<'2026-03-01' AND paid<amount ORDER BY ref;
```

A due date equal to the cutoff is not overdue.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
