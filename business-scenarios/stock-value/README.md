[Guide](../../GUIDE.md)

# Inventory valuation

Value the remaining units at their lot costs.

<details><summary>Compare your answer</summary>

```sql
SELECT SUM(units*cost) FROM lots;
```

Ten units at 50 plus five at 90. This exercise uses actual lot costs.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
