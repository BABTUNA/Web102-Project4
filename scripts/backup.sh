#!/usr/bin/env sh
set -eu

backup_dir="${BACKUP_DIR:-backups}"
timestamp="$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$backup_dir"

pg_dump \
  --format=custom \
  --no-owner \
  --no-privileges \
  --file="$backup_dir/inventory-$timestamp.dump" \
  "$DATABASE_URL"

echo "Created $backup_dir/inventory-$timestamp.dump"
