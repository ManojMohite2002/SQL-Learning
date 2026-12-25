SELECT upper(c.name), substr(o.ordered_on,1,7), round(o.amount / 1000.0, 2) FROM orders o JOIN customers c ON c.id=o.customer_id WHERE o.id=101;
