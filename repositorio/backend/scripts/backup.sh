#!/bin/bash
# Backup diário com timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="/mnt/external_usb/backups"
DB_NAME="beiroes_db"

docker exec beiroes_db_1 pg_dump -U $(cat /run/secrets/db_user) $DB_NAME > $BACKUP_DIR/db_backup_$TIMESTAMP.sql

# Enviar para a cloud (ex: Dropbox/Drive) via rclone
rclone copy $BACKUP_DIR/db_backup_$TIMESTAMP.sql remote:BeiroesBackups