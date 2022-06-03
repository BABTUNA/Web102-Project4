#!/usr/bin/env sh
set -eu

psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/01_schema.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/02_seed.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f tests/sql/01_core.sql
