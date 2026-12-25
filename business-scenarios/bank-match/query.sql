SELECT p.id FROM payments p LEFT JOIN bank b ON b.ref=p.id AND b.amount=p.amount WHERE b.ref IS NULL ORDER BY p.id;
