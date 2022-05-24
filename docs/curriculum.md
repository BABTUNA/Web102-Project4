# Applied database curriculum

## Goals

The labs move from relational modeling to a containerized inventory API. By the
end, a learner should be able to design a PostgreSQL schema, write and analyze
queries, protect data with constraints and roles, and operate a small Compose
stack.

## SQL labs

1. Model customers, products, orders, and inventory.
2. Build and seed the ecommerce schema.
3. Practice CRUD, joins, aggregation, subqueries, and CTEs.
4. Use window functions and reusable reporting views.
5. Explore transactions, constraints, indexes, functions, and triggers.
6. Configure roles, backups, restoration, and capstone verification.

## Docker and service labs

1. Wrap the schema with a small Flask inventory API.
2. Containerize the service with a non-root multi-stage image.
3. Connect Flask and PostgreSQL through Compose networking.
4. Add volumes, health checks, environment files, and Nginx.
5. Automate initialization and verify the complete stack.

## Capstone requirements

- PostgreSQL remains the source of truth for products, stock, and orders.
- The Flask service uses parameterized SQL through a repository layer.
- Images run without root privileges and do not contain development tools.
- Secrets are supplied at runtime and never committed.
- Health checks distinguish process startup from service readiness.
- SQL, API, and container workflows have repeatable verification commands.
