#!/bin/bash

BACKUP_DIR="/home/nandha/backups"
RESTORE_DIR="/home/nandha/restore"

mkdir -p "$RESTORE_DIR"

echo "Available backups:"
ls "$BACKUP_DIR"

echo "Enter backup file name to restore:"
read FILE

if [ ! -f "$BACKUP_DIR/$FILE" ]; then
  echo "Backup not found!"
  exit 1
fi

tar -xzf "$BACKUP_DIR/$FILE" -C "$RESTORE_DIR"

echo "Restore completed in $RESTORE_DIR"
