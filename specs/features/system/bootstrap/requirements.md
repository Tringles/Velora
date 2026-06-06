# System Bootstrap Requirements

## Goal

Provide the baseline Velora workspace for frontend, backend, Supabase Postgres, Redis, Celery worker, and Celery Beat development.

## Requirements

- The frontend renders a system status surface.
- The frontend calls only backend HTTP endpoints.
- The backend exposes health endpoints at `/health` and `/v1/health`.
- Backend and Celery integrations use SQLAlchemy, Redis, and shared environment conventions.
- Async task status is represented by the `tasks` table.
- Docker Compose defines `frontend`, `backend`, `redis`, `celery-worker`, and `celery-beat`.
