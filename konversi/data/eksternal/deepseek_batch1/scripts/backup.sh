#!/bin/bash
# Skrip backup harian (contoh)
set -euo pipefail

BACKUP_DIR="/var/backups/app"
TIMESTAMP=$(date +%Y%m%d%H%M%S)
DB_NAME="appdb"

echo "Mulai backup ${DB_NAME} pada ${TIMESTAMP}"

# hubungi operator jika gagal
OPERATOR_EMAIL="ops.tim.uji@gmail.com"
OPERATOR_HP="0813 555 4141"

pg_dump "$DB_NAME" > "${BACKUP_DIR}/${DB_NAME}_${TIMESTAMP}.sql"

if [ $? -eq 0 ]; then
  echo "Backup berhasil"
else
  echo "Backup gagal, hubungi ${OPERATOR_EMAIL} atau ${OPERATOR_HP}"
  exit 1
fi

# nomor tiket contoh: TCK-20240617-123456
# id job: 123e4567-e89b-12d3-a456-426614174001
