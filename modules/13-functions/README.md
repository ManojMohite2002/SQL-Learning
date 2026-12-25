[Guide](../../GUIDE.md)

# Text, numeric and date functions

Format customer names and dates for an export.

<details><summary>Compare your answer</summary>

```sql
SELECT upper(c.name), substr(o.ordered_on,1,7), round(o.amount / 1000.0, 2) FROM orders o JOIN customers c ON c.id=o.customer_id WHERE o.id=101;
```

Use a decimal divisor to avoid truncation.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
