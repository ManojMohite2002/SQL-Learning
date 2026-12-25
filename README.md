![SQL Learning by Manoj Mohite](assets/banners/sql.svg)

<div align="center">

[![Checks](https://github.com/ManojMohite2002/SQL-Learning/actions/workflows/sql.yml/badge.svg)](https://github.com/ManojMohite2002/SQL-Learning/actions/workflows/sql.yml) &nbsp; **SQLite / Node 24** &nbsp; · &nbsp; [**Explore the expanded guide →**](GUIDE.md)

</div>

<div align="center">

**20 lessons** &nbsp; / &nbsp; **10 business cases** &nbsp; / &nbsp; **8 tables** &nbsp; / &nbsp; **SQLite**

[Explore the data](datasets/sales/README.md) · [Practice](exercises/README.md) · [Quick reference](resources/README.md) · [Roadmap](ROADMAP.md)

</div>

## Why does a ₹4,000 order book show ₹5,200?

One order was paid in two installments. Joining the orders table directly to every payment with a left join repeats that order’s value. Follow the [reconciliation case](business-scenarios/reconciliation/README.md) to find the extra ₹1,200, or start with a single customer row below.

## Run the examples

From the repository root with Node.js 24, run the following command. It creates a fresh SQLite database in memory, checks every query against saved rows and prints each result. No npm packages or database login required.

```sh
node scripts/check.mjs --show
```

**Prefer a SQL editor?** Open a new SQLite database, run [schema.sql](datasets/sales/schema.sql) followed by [seed.sql](datasets/sales/seed.sql) once, then run a lesson’s query.sql. The examples use SQLite 3.37 or newer.

## Learning path

| Lesson | Business question |
| --- | --- |
| [01 · Columns and aliases](modules/01-select/README.md) | Who is in the customer directory? |
| [02 · Filtering a period](modules/02-where/README.md) | Which confirmed orders landed in February? |
| [03 · Unique values](modules/03-distinct/README.md) | Which cities are represented? |
| [04 · Aggregate functions](modules/04-aggregates/README.md) | What is the value of confirmed orders? |
| [05 · Grouping and HAVING](modules/05-group-by/README.md) | Which customers placed multiple confirmed orders? |
| [06 · Inner joins](modules/06-inner-join/README.md) | Who placed each confirmed order? |
| [07 · Outer joins](modules/07-left-join/README.md) | How many purchases did each customer make, including zero? |
| [08 · Manager hierarchy](modules/08-self-join/README.md) | Who reports to whom? |
| [09 · Scalar subqueries](modules/09-subqueries/README.md) | Which orders exceed the confirmed average? |
| [10 · Correlated subqueries](modules/10-correlated/README.md) | Which customers have never ordered? |
| [11 · Common table expressions](modules/11-cte/README.md) | Which orders still have an unpaid balance? |
| [12 · Window functions](modules/12-windows/README.md) | How much has been booked after each confirmed order? |

## Reporting lab

- [**Monthly bookings**](business-scenarios/monthly-sales/README.md) — Compare January and February. Count confirmed orders and total their value by month.
- [**Sales by representative**](business-scenarios/rep-performance/README.md) — Include every employee, even those without assigned customers. Rank by confirmed sales.
- [**Order reconciliation**](business-scenarios/reconciliation/README.md) — Show confirmed order value, money received and unpaid balance. Include split receipts and unpaid orders.

[More SQL and ERP reports](GUIDE.md)

## Core data model

```mermaid
erDiagram
    EMPLOYEES o|--o{ EMPLOYEES : manages
    EMPLOYEES ||--o{ CUSTOMERS : serves
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ PAYMENTS : receives
```

All names and transactions are fictional. Amounts are whole rupees. These are SQLite learning examples. [Dialect notes](resources/README.md) cover differences to check before adapting them to other systems.

[How to add a lesson](CONTRIBUTING.md) · [Test runner](scripts/check.mjs)

## Learning library

[Java Learning](https://github.com/ManojMohite2002/Java-Learning) · [Spring Framework Learning](https://github.com/ManojMohite2002/Spring-Framework-Learning) · [Web Development Learning](https://github.com/ManojMohite2002/Web-Development-Learning) · [JavaScript Mini Projects](https://github.com/ManojMohite2002/JavaScript-Mini-Projects) · [Computer Science Fundamentals](https://github.com/ManojMohite2002/Computer-Science-Fundamentals)

[Manoj Mohite](https://github.com/ManojMohite2002) · [NetSuite field notes](https://github.com/ManojMohite2002/NetSuite-Learning)

### Credits and reuse

This collection contains AI-assisted teaching examples and exercises. It uses fictional scenarios. The [MIT License](LICENSE-CODE.txt) applies to original source code, tests and scripts only. Standalone lessons, prose, datasets and artwork are excluded. Dependencies retain their own licenses.
