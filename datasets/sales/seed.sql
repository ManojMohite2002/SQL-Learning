INSERT INTO employees VALUES
    (1,'Mira',NULL), (2,'Ravi',1), (3,'Isha',1);

INSERT INTO customers VALUES
    (1,'Asha','Pune',2), (2,'Dev','Mumbai',3),
    (3,'Leela','Pune',2), (4,'Kabir','Delhi',3);

-- All amounts are whole INR. Dates use YYYY-MM-DD.
INSERT INTO orders VALUES
    (101,1,'2026-01-05',1200,'confirmed'),
    (102,2,'2026-01-20',800,'confirmed'),
    (103,1,'2026-02-02',600,'confirmed'),
    (104,3,'2026-02-10',500,'cancelled'),
    (105,2,'2026-02-10',1000,'confirmed'),
    (106,3,'2026-02-10',400,'confirmed');

INSERT INTO payments VALUES
    (1,101,500), (2,101,700), (3,102,500),
    (4,103,600), (5,105,1000);

INSERT INTO lots VALUES ('A','2026-01-01',10,50), ('B','2026-02-15',5,90);
INSERT INTO bills VALUES
 ('R1','AR','Dev','2026-02-01',800,500), ('R2','AR','Leela','2026-03-01',400,0),
 ('P1','AP','Saffron','2026-02-20',900,400), ('P2','AP','Saffron','2026-02-22',200,200);
INSERT INTO bank VALUES (1,500),(2,699),(3,500),(4,600);
