SELECT sku, CAST(julianday('2026-03-01')-julianday(received) AS INTEGER) FROM lots WHERE units>0 ORDER BY sku;
