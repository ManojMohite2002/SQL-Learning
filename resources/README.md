[SQL Learning](../README.md)

# Query review checklist

| Check | Question |
| --- | --- |
| Row count | What does one row represent before and after the join? |
| Missing records | Should customers with zero orders appear? |
| Status | Are cancellations excluded consistently? |
| Totals | Does grouping preserve the original amount? |
| Ties | Is the sort order deterministic? |

## Dialect notes

The runnable examples target SQLite. STRICT table definitions and PRAGMA settings are specific to this setup. When porting to Oracle, PostgreSQL or MySQL, review column types, date functions, NULL handling and foreign key configuration. Verify SuiteQL record names, joins and function support separately before adapting any report.

[SQLite SELECT reference](https://www.sqlite.org/lang_select.html) · [Window functions](https://www.sqlite.org/windowfunctions.html)
