SELECT partner, SUM(amount-paid) FROM bills WHERE kind='AP' AND due<'2026-03-01' GROUP BY partner HAVING SUM(amount-paid)>0 ORDER BY partner;
