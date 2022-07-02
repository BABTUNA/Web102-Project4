#!/usr/bin/env sh
set -eu

psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/01_schema.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/02_seed.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/09_constraints.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/07_reporting_views.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/10_indexes.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/11_functions_and_triggers.sql

if [ "${INSTALL_ROLES:-false}" = "true" ]; then
  psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/12_roles_and_permissions.sql
fi

echo "Database schema and sample data are ready."
