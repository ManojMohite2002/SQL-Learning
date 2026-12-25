WITH periods(m) AS (VALUES ('2026-01'), ('2026-02'), ('2026-03')) SELECT m,1200/3 FROM periods ORDER BY m;
