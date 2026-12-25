SELECT partner, SUM(amount) FROM bills WHERE kind='AP' GROUP BY partner ORDER BY partner;
