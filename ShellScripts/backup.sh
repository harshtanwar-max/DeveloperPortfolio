#!/usr/bin/env bash
# Author: Harsh Tanwar | K.R. Mangalam University (B.Tech CSE)

SOURCE_DIR="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

if [ -z "$SOURCE_DIR" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Directory '$SOURCE_DIR' does not exist."
  exit 1
fi

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"
PARENT_DIR=$(dirname "$SOURCE_DIR")
TARGET_BASENAME=$(basename "$SOURCE_DIR")

if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$TARGET_BASENAME"; then
  ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Success: Created '$ARCHIVE_NAME' (Size: $ARCHIVE_SIZE) at $ARCHIVE_PATH"
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $ARCHIVE_NAME ($ARCHIVE_SIZE) from $SOURCE_DIR" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_DIR'."
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: $SOURCE_DIR" >> "$LOG_FILE"
  exit 1
fi
