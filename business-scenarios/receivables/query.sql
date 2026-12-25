SELECT ref, CAST(julianday('2026-03-01')-julianday(due) AS INTEGER), amount-paid FROM bills WHERE kind='AR' AND due<'2026-03-01' AND paid<amount ORDER BY ref;
