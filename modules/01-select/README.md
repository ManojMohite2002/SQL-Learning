[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Columns and aliases

Who is in the customer directory?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT id, name AS customer FROM customers ORDER BY id;
```

```text
1  |  Asha
2  |  Dev
3  |  Leela
4  |  Kabir
```

An alias changes the output heading. Ordering by the primary key makes the result repeatable.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Sort by name. Which customer moves into third place?

<details>
<summary>Answer</summary>

Kabir.

</details>

[Next →](../02-where/README.md)
