#!/bin/bash

SOURCE_DIR="/var/www/html"
BACKUP_DIR="$HOME/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/website_backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_FILE" -C /var/www html

if [ $? -eq 0 ]; then
    echo "[SUCCESS] Website backed up successfully to: $BACKUP_FILE"
else
    echo "[ERROR] Website backup failed!"
    exit 1
fi
