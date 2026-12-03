\=== BERKAS: config/app.yaml ===

```
app:
  name: layanan-pelanggan
  environment: staging
  debug: false
  locale: id_ID
  timezone: Asia/Jakarta
  port: 8080
  session_timeout: 1800
  max_retries: 3
  logging: structured
  contact:
    name: "Ardi Pratama"
    email: "[[email|email_gmail|ardi.pratama.uji@gmail.com]]"
    phone: "[[hp|hp_awalan_0|0812 555 1234]]"
  support:
    enabled: true
    channel: internal
```

\=== BERKAS: config/database.toml ===

```
[database]
driver = "postgres"
host = "db.internal"
port = 5432
name = "service_staging"
ssl = true
pool_min = 2
pool_max = 12
timeout = 30
retry = 2
owner = "dev_team"
contact = "[[email|email_outlook|raka.wijaya.uji@outlook.com]]"
account_ref = "[[!nik|rekening|4826193741052863]]"
schema = "public"
migration = "auto"
```

\=== BERKAS: config/worker.env ===

```
APP_MODE=staging
WORKER_COUNT=4
QUEUE_NAME=notifications
QUEUE_TIMEOUT=45
LOG_LEVEL=info
CACHE_ENABLED=true
CACHE_TTL=600
RETRY_LIMIT=5
BATCH_SIZE=100
SENDER_NAME=Tim Notifikasi
SENDER_EMAIL=[[email|email_yahoo|nara.putri.uji@yahoo.com]]
SENDER_PHONE=[[hp|hp_awalan_62|+62 812 555 6789]]
FEATURE_DIGEST=true
METRICS_PORT=9090
HEALTH_PATH=/health
```

\=== BERKAS: config/feature_flags.json ===

```
{
  "application": "portal-internal",
  "version": "2.4.1",
  "features": {
    "new_dashboard": true,
    "export_csv": true,
    "beta_search": false
  },
  "limits": {
    "page_size": 50,
    "max_upload_mb": 20
  },
  "contact": {
    "name": "Mira Lestari",
    "email": "[[email|email_icloud|mira.lestari.uji@icloud.com]]"
  },
  "region": "ap-southeast-1",
  "maintenance": false,
  "cache_key": "dashboard-v2",
  "build": 241,
  "trace": "[[!nik|uuid|8d6f3a21-4c7b-4e90-a125-9f28c7d30011]]"
}
```

\=== BERKAS: config/logging.ini ===

```
[logging]
level=INFO
format=json
rotate=true
max_size_mb=20
backup_count=7
include_timestamp=true
include_request_id=true
mask_secrets=true
output=stdout
[contact]
operator=Bagas
email=bagas.ramadhan.uji@gmail.com
[filters]
drop_health_checks=true
drop_metrics=true
[retention]
days=14
compress=true
[debug]
enabled=false
```

\=== BERKAS: config/feature_matrix.yaml ===

```
features:
  search:
    enabled: true
    min_query_length: 2
  export:
    enabled: true
    format: csv
  notifications:
    enabled: false
  audit:
    enabled: true
users:
  default_role: viewer
  max_sessions: 3
  contact_email: "[[email|email_proton|dian.kusuma.uji@proton.me]]"
  contact_phone: "[[hp|hp_awalan_62|628125551234]]"
limits:
  request_per_minute: 120
  upload_bytes: 10485760
  report_days: 30
metadata:
  owner: platform
  revision: 12
```

\=== BERKAS: src/config.ts ===

```
export const settings = {
  appName: "portal-service",
  environment: "development",
  port: 3000,
  logLevel: "debug",
  locale: "id-ID",
  retryCount: 3,
  requestTimeout: 15000,
  cacheEnabled: true,
  contact: {
    name: "Tara Anindya",
    email: "tara.anindya.uji@hotmail.com"
  },
  flags: {
    audit: true,
    export: false
  },
  paths: {
    health: "/health",
    metrics: "/metrics"
  },
  buildNumber: 42
};
```

\=== BERKAS: src/phone_format.py ===

```
import reDEFAULT_COUNTRY = "ID"MAX_ATTEMPTS = 3def normalize_phone(value):    value = value.strip()    value = re.sub(r"[ .-]", "", value)    if value.startswith("+62"):        return "0" + value[3:]    if value.startswith("62"):        return "0" + value[2:]    return valuedef is_configured(value):    return bool(value)def main():    sample = "0812 555 9087"    contact = "Nina"    print(normalize_phone(sample))    print(contact)if __name__ == "__main__":    main()
```

\=== BERKAS: src/settings.js ===

```
const config = {
  app: "helpdesk",
  environment: "test",
  port: 8081,
  contact: {
    name: "Reno Mahesa",
    email: "reno.mahesa.uji@gmail.com",
    phone: "0813-555-2468"
  },
  logging: {
    level: "info",
    json: true
  },
  limits: {
    retries: 4,
    pageSize: 25
  },
  flags: {
    notifications: true,
    export: false
  }
};

module.exports = config;
```

\=== BERKAS: src/customer.go ===

```
package main

import (
    "fmt"
)

type Customer struct {
    Name  string
    Email string
    Phone string
}

func main() {
    customer := Customer{
        Name:  "Sari Puspita",
        Email: "sari.puspita.uji@outlook.com",
        Phone: "0812 555 4567",
    }
    fmt.Println(customer.Name)
    fmt.Println(customer.Email)
}
```

\=== BERKAS: src/EmailSettings.java ===

```
package internal.config;

public class EmailSettings {
    private String host = "mail.internal";
    private int port = 587;
    private boolean tls = true;
    private String sender = "Portal Sistem";
    private String replyTo = "bima.hartono.uji@yahoo.com";
    private int timeoutSeconds = 20;
    private int maxRetries = 3;

    public String getHost() {
        return host;
    }

    public int getPort() {
        return port;
    }
}
```

\=== BERKAS: src/contact.php ===

```
<?php
$config = [
    "app" => "service-center",
    "environment" => "testing",
    "contact" => [
        "name" => "Laras Wening",
        "email" => "laras.wening.uji@icloud.com",
        "phone" => "0812.555.7890"
    ],
    "logging" => [
        "level" => "warning",
        "enabled" => true
    ],
    "limits" => [
        "retries" => 2,
        "timeout" => 30
    ]
];
?>
```

\=== BERKAS: src/connection.sql ===

```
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
```

\=== BERKAS: src/user_config.rs ===

```
struct UserConfig {
    display_name: String,
    email: String,
    retries: u8,
}

impl UserConfig {
    fn is_valid(&self) -> bool {
        !self.display_name.is_empty()
            && self.retries > 0
    }
}

fn main() {
    let user = UserConfig {
        display_name: String::from("Dara"),
        email: String::from("dara.nirmala.uji@gmail.com"),
        retries: 3,
    };
    println!("{}", user.is_valid());
}
```

\=== BERKAS: src/contact_service.rb ===

```
class ContactService
  DEFAULT_LOCALE = "id"
  MAX_RETRIES = 3

  def initialize
    @name = "Gilang"
    @email = "gilang.prakoso.uji@outlook.com"
    @enabled = true
  end

  def enabled?
    @enabled
  end

  def contact_name
    @name
  end
end
```

\=== BERKAS: src/profile_config.xml ===

```
<?xml version="1.0" encoding="UTF-8"?>
<configuration>
  <application name="customer-portal">
    <environment>staging</environment>
    <port>8080</port>
    <locale>id_ID</locale>
  </application>
  <contact>
    <name>Intan Maharani</name>
    <email>intan.maharani.uji@yahoo.com</email>
    <phone>0812 555 3019</phone>
  </contact>
  <logging>
    <level>INFO</level>
    <enabled>true</enabled>
  </logging>
  <limits>
    <retries>3</retries>
    <timeout>30</timeout>
  </limits>
</configuration>
```

\=== BERKAS: src/healthcheck.sh ===

```
#!/usr/bin/env bash

APP_NAME="worker-service"
APP_PORT=8080
HEALTH_PATH="/health"
MAX_RETRIES=3
SLEEP_SECONDS=2

check_health() {
    curl -fsS "http://localhost:${APP_PORT}${HEALTH_PATH}"
}

print_status() {
    echo "${APP_NAME}: checking service"
}

print_status
check_health
```

\=== BERKAS: src/ContactConfig.cs ===

```
namespace Internal.Configuration
{
    public class ContactConfig
    {
        public string Name { get; set; } = "Nanda";
        public string Email { get; set; } = "nanda.putri.uji@icloud.com";
        public string Phone { get; set; } = "0812 555 6701";
        public bool Enabled { get; set; } = true;
        public int RetryLimit { get; set; } = 3;
        public int TimeoutSeconds { get; set; } = 30;
    }
}
```

\=== BERKAS: src/contact_config.c ===

```
#include <stdio.h>

struct ContactConfig {
    char *name;
    char *email;
    int retries;
};

int main(void) {
    struct ContactConfig config = {
        "Rafi",
        "rafi.pratama.uji@gmail.com",
        3
    };

    printf("%s\n", config.name);
    return 0;
}
```

\=== BERKAS: src/notification_config.kt ===

```
data class NotificationConfig(
    val senderName: String,
    val senderEmail: String,
    val enabled: Boolean,
    val retryLimit: Int
)

fun main() {
    val config = NotificationConfig(
        senderName = "Vina",
        senderEmail = "vina.ardiani.uji@outlook.com",
        enabled = true,
        retryLimit = 3
    )
    println(config.enabled)
}
```

\=== BERKAS: src/service_config.swift ===

```
struct ServiceConfig {
    let name: String
    let environment: String
    let contact: String
    let enabled: Bool
    let retries: Int
}

let config = ServiceConfig(
    name: "report-service",
    environment: "staging",
    contact: "0812 555 8426",
    enabled: true,
    retries: 3
)

print(config.name)
```

\=== BERKAS: src/identity_rules.md ===

```
# Identity configuration

This module stores test-only identity settings.

- Application: identity-service
- Environment: staging
- Default locale: id_ID
- Maximum retries: 3
- Cache duration: 300 seconds

## Contact sample

Name: Bayu Wicaksana
Email: bayu.wicaksana.uji@gmail.com
Phone: 0812 555 3914

## Validation

The service checks field presence before saving.
Email validation is case-insensitive.
Phone normalization removes spaces and punctuation.
The validation report is written to the local test log.

## Notes

This configuration is not used in production.
```

SELESAI: 20 berkas, 40 positif, 0 pengecoh