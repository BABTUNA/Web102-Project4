# Troubleshooting

## Setup cannot reach PostgreSQL

Run `docker compose ps` and check that `db` is healthy. Inspect database logs
with `docker compose logs db`. Confirm that `.env` exists and that the same
database name, user, and password reach both services.

## API starts but requests fail

Check `docker compose logs app`. A running Gunicorn process does not prove that
the schema exists; run the setup profile before calling inventory routes.

## Nginx returns 502

Confirm that the app health check is passing and that both `proxy` and `app`
join the `frontend` network. Containers should use the service name `app`, not
`localhost`, to reach Flask.

## Seed or role scripts fail on a second run

The labs intentionally expose which operations are not idempotent. Use
`make reset` for a clean database, or adjust the exercise with guarded DDL.

## Permission denied during a lab

Check the active role with `SELECT current_user`. Schema changes and role
creation require the administrator exercise role, while the application and
analyst roles are deliberately restricted.
