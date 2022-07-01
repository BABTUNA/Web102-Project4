# Environment configuration

Copy `.env.example` to `.env`, replace the example database password, and keep
the resulting file local. Compose reads it for PostgreSQL and Flask settings.

The example contains no real secret and is safe to commit. Production values
belong in the deployment platform's secret store rather than a repository or
container image.
