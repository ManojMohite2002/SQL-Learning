[Guide](../../GUIDE.md)

# Triggers and auditing

Inspect the trigger attached to the receipts table.

<details><summary>Compare your answer</summary>

```sql
SELECT name FROM sqlite_schema WHERE type='trigger' AND tbl_name='payments';
```

An AFTER INSERT trigger appends the payment ID. The audit row participates in the same transaction.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
