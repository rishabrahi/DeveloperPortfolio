#!/usr/bin/env bash
# Author: Rishab Rahi
# Purpose: Create a timestamped compressed backup of a folder.

set -u

usage() {
  echo "Usage: ./ShellScripts/backup.sh <source-folder>"
}

if [[ $# -ne 1 ]]; then
  usage
  exit 1
fi

SOURCE="$1"
if [[ ! -d "$SOURCE" ]]; then
  echo "Error: folder does not exist: $SOURCE" >&2
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
  SIZE="$(du -h "$ARCHIVE" | awk '{print $1}')"
  MESSAGE="SUCCESS: ${ARCHIVE} (${SIZE})"
  echo "$MESSAGE"
  printf '%s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$MESSAGE" >> "$LOG_FILE"
else
  MESSAGE="FAILED: backup could not be created for ${SOURCE}"
  echo "$MESSAGE" >&2
  printf '%s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$MESSAGE" >> "$LOG_FILE"
  exit 1
fi
