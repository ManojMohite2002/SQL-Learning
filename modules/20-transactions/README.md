[Guide](../../GUIDE.md)

# DML and rollback

Check that the temporary payment was rolled back.

<details><summary>Compare your answer</summary>

```sql
SELECT COUNT(*) FROM receipt_log WHERE payment_id=99;
```

The runner begins a transaction, inserts payment 99, confirms the trigger ran, updates and deletes it, then rolls back. DML changes rows. Transaction control defines the unit of work.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
