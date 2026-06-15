#!/usr/bin/env bash

set -euo pipefail

if ! command -v tar >/dev/null 2>&1; then
    echo "Error: tar is not installed"
    exit 1
fi

if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_directory>"
    exit 1
fi

LOG_DIR="$1"
ARCHIVE_DIR="./archives"
LOG_FILE="./archive.log"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${ARCHIVE_DIR}/${ARCHIVE_NAME}"

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: directory does not exist: $LOG_DIR"
    exit 1
fi

mkdir -p "$ARCHIVE_DIR"

echo "Archiving logs from: $LOG_DIR"

tar -czf "$ARCHIVE_PATH" "$LOG_DIR" 2>/dev/null

if [ ! -f "$ARCHIVE_PATH" ]; then
    echo "Error: archive was not created"
    exit 1
fi

ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')

echo "Archive created: $ARCHIVE_PATH"
echo "Archive size: $ARCHIVE_SIZE"

echo "$(date '+%Y-%m-%d %H:%M:%S') | source=$LOG_DIR | archive=$ARCHIVE_PATH | size=$ARCHIVE_SIZE" >> "$LOG_FILE"
