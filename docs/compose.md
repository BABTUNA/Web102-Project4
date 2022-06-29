# Compose networking

Compose creates a private `backend` network. The Flask container reaches
PostgreSQL through the service name `db`; container IP addresses are not part
of the configuration.

Set `POSTGRES_PASSWORD` in the shell before starting the stack. Published ports
support local labs; later exercises place Nginx in front of the API.

`postgres_data` keeps database files across container replacement. `app_data`
is reserved for generated reports. A read-only source bind mount makes local
Flask edits visible during development without allowing the container to edit
the host package.
