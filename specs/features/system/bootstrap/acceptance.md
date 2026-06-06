# Acceptance Criteria

- `scripts/check-workspace.sh` reports the workspace structure is ready.
- `scripts/validate-all.sh` completes without structural failures when local tools are unavailable.
- Frontend code does not import backend-only infrastructure clients.
- Backend files do not reference a Supabase service role key.
- Docker Compose includes frontend, backend, redis, celery-worker, and celery-beat services.
