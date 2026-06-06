# Velora

Velora is a monorepo for a Next.js frontend, FastAPI backend, Redis/Celery async workers, Celery Beat scheduler, and Supabase managed Postgres.

## Architecture

```txt
Browser -> frontend -> backend -> SQLAlchemy -> Supabase Postgres
backend -> Redis -> celery-worker -> SQLAlchemy -> Supabase Postgres
celery-beat -> Redis -> celery-worker
```

Frontend code calls the backend only. Backend and Celery workers are the only application processes that access the database.

## Directory Structure

```txt
Velora/
  frontend/   # Next.js application
  backend/    # FastAPI application
  supabase/   # Supabase config, schemas, migrations, seed data
  packages/   # Shared libraries and generated clients
  infra/      # Docker and deployment-related files
  specs/      # Feature specs and contracts
  scripts/    # Local validation and dev helpers
```

## Local Development

Copy `.env.example` to `.env` and adjust secrets before running local services.

Create and activate the Python environment:

```sh
conda env create -f environment.yml
conda activate velora
```

If the environment already exists after dependency changes:

```sh
conda activate velora
python -m pip install -r requirements.txt
```

```sh
docker compose -f infra/docker-compose.local.yml up --build
```

Useful validation commands:

```sh
scripts/check-workspace.sh
scripts/validate-all.sh
```
