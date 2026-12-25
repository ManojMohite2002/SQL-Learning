[Guide](../../GUIDE.md)

# UNION versus UNION ALL

Combine two lists of order references.

<details><summary>Compare your answer</summary>

```sql
SELECT id FROM orders WHERE id<=102 UNION ALL SELECT id FROM orders WHERE id=102 ORDER BY id;
```

UNION removes the duplicate. UNION ALL preserves both events.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
