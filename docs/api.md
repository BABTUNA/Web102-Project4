# Inventory API

The Flask application uses an application factory so tests and deployment can
provide different settings. The first route is a process-level health check:

```http
GET /health
```

```json
{"service": "inventory-api", "status": "ok"}
```

Database readiness is added separately so a running Flask process is not
mistaken for a usable application.
