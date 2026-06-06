# Test Plan

## Automated

- Run `scripts/check-workspace.sh`.
- Run `scripts/validate-all.sh`.
- Run backend tests when Python dependencies are installed.
- Run frontend lint and typecheck when Node dependencies are installed.
- Run Docker Compose config validation when Docker is installed.

## Manual

- Start local services with `docker compose -f infra/docker-compose.local.yml up --build`.
- Open `http://localhost:3000`.
- Confirm `http://localhost:8000/health` returns a healthy response.
