[SQL Learning](../../README.md) / [Dataset](../../datasets/sales/README.md)

# Outer joins

How many purchases did each customer make, including zero?

Try writing the query before expanding the solution.

<details>
<summary>Query and expected rows</summary>

```sql
SELECT c.name, COUNT(o.id) AS purchases FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.id AND o.status = 'confirmed'
GROUP BY c.id, c.name ORDER BY c.id;
```

```text
Asha  |  2
Dev  |  2
Leela  |  1
Kabir  |  0
```

The status condition belongs in ON to preserve customers without a match. COUNT(o.id) ignores the unmatched NULL.

</details>

[SQL file](query.sql) · [Expected data](expected.json)

### Change one thing

Replace COUNT(o.id) with COUNT(*). What changes?

<details>
<summary>Answer</summary>

Kabir gets a misleading count of one.

</details>

[← Previous](../06-inner-join/README.md) · [Next →](../08-self-join/README.md)
