WITH RECURSIVE team(id, depth) AS (
  SELECT id, 0 FROM employees WHERE manager_id IS NULL
  UNION ALL
  SELECT e.id, t.depth+1 FROM employees e JOIN team t ON e.manager_id=t.id
  WHERE t.depth < 10
)
SELECT id, depth FROM team ORDER BY depth,id;
