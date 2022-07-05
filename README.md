# SQL and Docker Applied Labs

Hands-on PostgreSQL 14, Docker Compose, Flask, and Nginx labs built around an
ecommerce inventory service.

Start with [the curriculum](docs/curriculum.md).

## Stack

| Component | Version |
| --- | --- |
| PostgreSQL | 14 |
| Docker Engine | 20.10 |
| Docker Compose | v2 |
| Python | 3.10 |
| Flask | 2.2 |
| Nginx | 1.22 |

## Repository map

```text
sql/                    schema, seed data, queries, roles, and reports
inventory_service/      Flask application and PostgreSQL repository
tests/sql/              database assertions
tests/container/        composed-stack workflow
scripts/                setup, backup, and restore commands
nginx/                  reverse-proxy configuration
docs/                   lab notes and troubleshooting
compose.yaml            PostgreSQL, Flask, Nginx, and setup services
Dockerfile              non-root multi-stage application image
```

## Quick start

```shell
cp .env.example .env
# Edit POSTGRES_PASSWORD in .env.
docker compose up -d db
docker compose --profile tools run --rm setup
docker compose up --build app proxy
curl http://localhost:8080/health
curl http://localhost:8080/api/products
```

Stop the stack with `docker compose down`. Run `make reset` only when you also
want to delete the named database and application volumes.

## Lab order

1. Read the [data model](docs/data-model.md), then apply `01_schema.sql` and
   `02_seed.sql`.
2. Work through CRUD, joins, CTEs, window functions, and views in filename order.
3. Add constraints, indexes, functions, triggers, and roles.
4. Use the backup scripts and SQL capstone verification.
5. Explore the Flask repository and routes.
6. Build the image and add Compose services one operational concern at a time.

## Guides

- [Architecture](docs/architecture.md)
- [API](docs/api.md)
- [Compose networking](docs/compose.md)
- [Environment configuration](docs/environment.md)
- [Backup and restore](docs/backup-and-restore.md)
- [Query-plan analysis](docs/explain.md)
- [Container testing](docs/container-testing.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Retrospective](docs/retrospective.md)

## Repository recovery disclosure

This repository was reconstructed in 2026 from surviving project notes after
the original repository was lost. Commit dates preserve the documented
May-July 2022 development window. This history is a reconstruction of that
work, not the original Git object database.

## License

MIT
