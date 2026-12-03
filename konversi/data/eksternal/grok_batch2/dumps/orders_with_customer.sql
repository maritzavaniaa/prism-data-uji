-- Combined dump for reporting
CREATE TABLE order_customer_view AS
SELECT o.order_id, o.amount, c.nik, c.phone, c.email
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- Sample data insert
INSERT INTO order_customer_view (order_id, amount, nik, phone, email) VALUES
('ORD-9001', 750000, '3171082509950000', '08125553456', 'budi.santoso4.uji@gmail.com'),
('ORD-9002', 1200000, '3273086508890000', '0812-555-6789', 'siti.rahayu4.uji@yahoo.com'),
('ORD-9003', 450000, '3578081505790000', '0813 555 9012', 'ahmad.fauzi4.uji@outlook.com'),
('ORD-9004', 2100000, '1471084509990000', '+628145552345', 'dewi.lestari4.uji@gmail.com'),
('ORD-9005', 890000, '5171082504920000', '628155558901', 'rina.marlina4.uji@icloud.com');

-- Additional notes
-- transaction_ref: TRX-20241120-00001234
-- amount_str: 15000000
-- system_mail: admin@system.local
