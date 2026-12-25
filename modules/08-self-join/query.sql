SELECT e.name, m.name AS manager FROM employees AS e
LEFT JOIN employees AS m ON m.id = e.manager_id ORDER BY e.id;
