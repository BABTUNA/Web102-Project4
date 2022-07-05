# Lab retrospective

## Results

The project grew one concern at a time: relational design, query fluency,
database integrity, API access, image construction, service orchestration, and
repeatable verification. Keeping the SQL visible made it easier to connect API
behavior to constraints, locks, query plans, and permissions.

The most useful operational lesson was that startup order and readiness are
different. Compose dependencies, PostgreSQL readiness, application health, and
proxy availability each answer a different question.

## What I would improve next

- Track schema changes with numbered forward migrations instead of rebuilding.
- Validate every order item before entering the repository transaction.
- Add structured logging and request identifiers across Nginx and Flask.
- Terminate TLS outside the local lab and tighten proxy security headers.
- Pin container images by digest and add dependency and image scanning.
- Separate unit, database, and full-stack CI jobs for faster feedback.

## Recovery note

The original repository was lost. This reconstruction follows the surviving
lab outline and development schedule. The author and committer dates reflect
the documented 2022 work, but commit hashes differ from the deleted history.
