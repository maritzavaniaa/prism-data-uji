-- Audit log dengan referensi data pelanggan
INSERT INTO audit_log (event_time, actor, target_nik, target_phone, target_email, action) VALUES
('2024-11-26 08:00:00', 'system', '3171142509980000', '08125554567', 'budi.santoso7.uji@gmail.com', 'view'),
('2024-11-26 08:15:22', 'admin', '3273136508910000', '0812-555-8901', 'siti.rahayu6.uji@yahoo.com', 'update'),
('2024-11-26 09:02:11', 'user', '3578131505810000', '0813 555 2345', 'ahmad.fauzi6.uji@outlook.com', 'export'),
('2024-11-26 09:45:00', 'system', '1471134509930000', '+628145557890', 'dewi.lestari6.uji@gmail.com', 'login'),
('2024-11-26 10:30:45', 'admin', '5171132504970000', '628155551234', 'rina.marlina9.uji@icloud.com', 'delete_request');

-- Non-PII fields for testing false positives
-- session: sess_abcdef1234567890
-- amount: 9999999
-- noreply: noreply@audit.system
