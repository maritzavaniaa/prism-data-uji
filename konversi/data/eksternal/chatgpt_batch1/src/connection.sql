CREATE TABLE service_config (
    id INTEGER PRIMARY KEY,
    service_name VARCHAR(80),
    enabled BOOLEAN,
    retry_count INTEGER,
    timeout_seconds INTEGER
);

INSERT INTO service_config VALUES
(1, 'notification-worker', TRUE, 3, 30);

CREATE TABLE contact_config (
    id INTEGER PRIMARY KEY,
    contact_name VARCHAR(80),
    contact_email VARCHAR(120),
    active BOOLEAN
);

INSERT INTO contact_config VALUES
(1, 'Fajar Nirmala', 'fajar.nirmala.uji@proton.me', TRUE);

CREATE INDEX idx_service_name ON service_config(service_name);
