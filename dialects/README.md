[Guide](../GUIDE.md)

# Portability lab

The [SQLite queries](../README.md) run in CI. The following standalone scalar functions are practice scripts for disposable databases on other engines. Each should return 700 for 4000 less 3300. They have not been executed on those engines.

- [Oracle PL/SQL](oracle/balance.sql)
- [PostgreSQL](postgresql/balance.sql)
- [MySQL](mysql/balance.sql)

A function returns a value in a query. A stored procedure is invoked as a routine. SQLite has no native CREATE PROCEDURE. For access control on server databases, distinguish DCL (GRANT and REVOKE) from DML (INSERT, UPDATE and DELETE). Use a read-only reporting role for exercises that only need SELECT.
