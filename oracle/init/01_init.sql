CREATE TABLE lakeuser.orders (
    order_id NUMBER PRIMARY KEY,
    order_date DATE,
    customer_id NUMBER,
    total_price NUMBER(12,2)
);

INSERT INTO lakeuser.orders VALUES (1, DATE '2026-01-01', 101, 150000);
INSERT INTO lakeuser.orders VALUES (2, DATE '2026-01-02', 102, 250000);
INSERT INTO lakeuser.orders VALUES (3, DATE '2026-01-03', 101, 300000);

COMMIT;