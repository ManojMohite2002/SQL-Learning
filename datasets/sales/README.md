[SQL Learning](../../README.md)

# Fictional sales ledger

| Table | Rows | One row represents |
| --- | ---: | --- |
| employees | 3 | A team member with an optional manager |
| customers | 4 | A customer assigned to one representative |
| orders | 6 | A confirmed or cancelled order |
| payments | 5 | A receipt against one order |

Use [schema.sql](schema.sql) and [seed.sql](seed.sql) in that order in a fresh database. Dates are ISO text. Amounts are positive integers in whole INR.

## Cases to watch

- Order 101 has two payments of 500 and 700.
- Order 102 has a partial payment of 500 against 800.
- Order 104 was cancelled. Exclude it from confirmed totals.
- Order 106 has no receipts. Kabir has no orders.
- Orders 105 and 106 share a date. Use the order ID to make their sequence deterministic.

This exercise treats every payment as final. There are no refunds, tax adjustments or foreign currencies.

The additional tables are lots, bills, bank and receipt_log. Vendor and customer bills are an independent exercise. The sample bank statement intentionally differs from the receipt ledger.
