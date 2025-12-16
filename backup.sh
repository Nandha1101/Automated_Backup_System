#!/bin/bash

# Load config
source /home/nandha/backup/config.sh

DATE=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup_$DATE.tar.gz"

echo "----------------------" >> "$LOG_FILE"
echo "Backup started at $(date)" >> "$LOG_FILE"

# Check source
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Source directory not found!" >> "$LOG_FILE"
  exit 1
fi

# Create backup
tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR"

# Verify backup
if [ -f "$BACKUP_DIR/$BACKUP_NAME" ]; then
  echo "Backup created: $BACKUP_NAME" >> "$LOG_FILE"
else
  echo "Backup failed!" >> "$LOG_FILE"
  exit 1
fi

# Rotation
cd "$BACKUP_DIR" || exit 1
COUNT=$(ls backup_*.tar.gz 2>/dev/null | wc -l)

if [ "$COUNT" -gt "$MAX_BACKUPS" ]; then
  REMOVE=$((COUNT - MAX_BACKUPS))
  ls backup_*.tar.gz | head -n $REMOVE | xargs rm -f
  echo "Old backups removed: $REMOVE" >> "$LOG_FILE"
fi

echo "Backup finished at $(date)" >> "$LOG_FILE"

