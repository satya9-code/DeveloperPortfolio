#!/bin/bash
# Backs up a folder into a timestamped .tar.gz
# Usage: ./backup.sh <source_folder> [destination_folder]
SRC="$1"; DEST="${2:-$HOME/backups}"
if [ -z "$SRC" ] || [ ! -d "$SRC" ]; then
  echo "Usage: $0 <source_folder> [destination_folder]"; exit 1
fi
mkdir -p "$DEST"
FILE="$DEST/backup_$(basename "$SRC")_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$FILE" "$SRC" && echo "Backup created: $FILE" || echo "Backup failed"
