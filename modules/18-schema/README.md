[Guide](../../GUIDE.md)

# DDL and constraints

Find the parent key used by order rows.

<details><summary>Compare your answer</summary>

```sql
SELECT "table", "from", "to" FROM pragma_foreign_key_list('orders');
```

DDL defines tables and constraints. Keeping customer contact data in one table avoids repeating it on every order.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
