[Guide](../../GUIDE.md)

# Bank matching

Find unmatched receipts by amount and reference.

<details><summary>Compare your answer</summary>

```sql
SELECT p.id FROM payments p LEFT JOIN bank b ON b.ref=p.id AND b.amount=p.amount WHERE b.ref IS NULL ORDER BY p.id;
```

Receipt 2 has a different bank amount. Receipt 5 is missing. Real matching also needs bank-only entries and duplicate handling.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
