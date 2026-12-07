#!/usr/bin/env bash
# ==============================================================================
# Script Name : backup_project.sh
# Description : Creates a timestamped compressed archive of a target directory.
# Usage       : ./backup_project.sh <directory_to_backup>
# Author      : Kartik Kandpal
# Course      : Beginner Developer Ecosystem (Q2 - CO2)
# ==============================================================================

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <directory_to_backup>"
  exit 1
fi

SOURCE_DIR="$1"
BACKUP_DIR="./backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Directory '$SOURCE_DIR' does not exist."
  exit 1
fi

mkdir -p "$BACKUP_DIR"
ARCHIVE="${BACKUP_DIR}/$(basename "$SOURCE_DIR")_backup_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE" "$SOURCE_DIR"
echo "[SUCCESS] Compressed backup created at: ShellScripts/$ARCHIVE"
