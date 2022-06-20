#!/usr/bin/env sh
set -eu

if [ "$#" -ne 1 ]; then
  echo "usage: scripts/restore.sh BACKUP_FILE" >&2
  exit 2
fi

pg_restore \
  --clean \
  --if-exists \
  --no-owner \
  --no-privileges \
  --dbname="$RESTORE_DATABASE_URL" \
  "$1"

psql "$RESTORE_DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/13_verify_restore.sql
