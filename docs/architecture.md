# Architecture

```mermaid
flowchart LR
    Client -->|HTTP :8080| Nginx
    Nginx -->|HTTP :8000| Flask
    Flask --> Repository
    Repository -->|pooled SQL| PostgreSQL
    Setup[setup profile] -->|schema and seed SQL| PostgreSQL
    PostgreSQL --> Volume[(postgres_data)]
```

Nginx is the only service published for API traffic. Flask joins the frontend
and backend networks, while PostgreSQL joins only the backend network. The
application repository owns parameterized SQL and transaction boundaries.

The database protects invariants even if another client bypasses Flask.
Constraints reject invalid values, triggers keep inventory and audit rows in
sync, and group roles follow least privilege. Runtime credentials enter through
environment configuration rather than source files or images.

## Request flow

1. Nginx applies a request-size limit and basic per-address rate limit.
2. Flask validates the JSON shape and selects a repository operation.
3. The repository borrows a pooled connection and binds SQL parameters.
4. PostgreSQL applies constraints and commits or rolls back the operation.
5. The connection is returned to the pool and Flask serializes the result.
