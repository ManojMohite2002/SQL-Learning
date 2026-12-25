[Guide](../../GUIDE.md)

# Recursive CTE

Find every reporting level.

<details><summary>Compare your answer</summary>

```sql
WITH RECURSIVE team(id, depth) AS (
  SELECT id, 0 FROM employees WHERE manager_id IS NULL
  UNION ALL
  SELECT e.id, t.depth+1 FROM employees e JOIN team t ON e.manager_id=t.id
  WHERE t.depth < 10
)
SELECT id, depth FROM team ORDER BY depth,id;
```

Start at the root. Each step follows one manager link. The depth guard limits traversal and assumes at most ten levels.

[Expected rows](expected.json) · [Run this query](query.sql)

</details>
