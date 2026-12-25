[SQL Learning](../README.md)

# Reporting challenges

Write each query before opening its solution. Identify what one row of the result represents first.

### 1. Monthly bookings

Compare January and February. Count confirmed orders and total their value by month.

[Compare your answer](../business-scenarios/monthly-sales/README.md)

### 2. Sales by representative

Include every employee, even those without assigned customers. Rank by confirmed sales.

[Compare your answer](../business-scenarios/rep-performance/README.md)

### 3. Order reconciliation

Show confirmed order value, money received and unpaid balance. Include split receipts and unpaid orders.

[Compare your answer](../business-scenarios/reconciliation/README.md)

### Bonus · Explain the discrepancy

Run this query in the sample database.

```sql
SELECT SUM(o.amount)
FROM orders AS o LEFT JOIN payments AS p ON p.order_id = o.id
WHERE o.status = 'confirmed';
```

<details>
<summary>Why does it return 5200?</summary>

Order 101 appears twice. Group payments by order before joining. SUM(DISTINCT o.amount) is unreliable because separate orders may share the same amount.

</details>
