PRAGMA foreign_keys = ON;

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    manager_id INTEGER REFERENCES employees(id)
) STRICT;

CREATE TABLE customers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    rep_id INTEGER NOT NULL REFERENCES employees(id)
) STRICT;

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    ordered_on TEXT NOT NULL,
    amount INTEGER NOT NULL CHECK(amount > 0),
    status TEXT NOT NULL CHECK(status IN ('confirmed','cancelled'))
) STRICT;

CREATE TABLE payments (
    id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    amount INTEGER NOT NULL CHECK(amount > 0)
) STRICT;

CREATE INDEX orders_customer ON orders(customer_id);
CREATE INDEX payments_order ON payments(order_id);

CREATE VIEW confirmed_orders AS SELECT * FROM orders WHERE status='confirmed';
CREATE TABLE receipt_log(payment_id INTEGER) STRICT;
CREATE TRIGGER log_receipt AFTER INSERT ON payments
BEGIN INSERT INTO receipt_log VALUES (NEW.id); END;
CREATE TABLE lots(sku TEXT PRIMARY KEY, received TEXT, units INTEGER, cost INTEGER) STRICT;
CREATE TABLE bills(ref TEXT PRIMARY KEY, kind TEXT, partner TEXT, due TEXT, amount INTEGER, paid INTEGER) STRICT;
CREATE TABLE bank(ref INTEGER PRIMARY KEY, amount INTEGER) STRICT;
