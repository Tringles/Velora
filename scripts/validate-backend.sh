#!/usr/bin/env bash
set -euo pipefail

if [ ! -f backend/pyproject.toml ]; then
  echo "missing: backend/pyproject.toml"
  exit 1
fi

python_cmd="${PYTHON:-python}"

if command -v "$python_cmd" >/dev/null 2>&1 \
  && "$python_cmd" -m ruff --version >/dev/null 2>&1; then
  "$python_cmd" -m ruff check backend
else
  echo "skip: ruff is not installed"
fi

if command -v "$python_cmd" >/dev/null 2>&1 \
  && "$python_cmd" -c "import celery, fastapi, pydantic_settings, redis, sqlalchemy" >/dev/null 2>&1 \
  && "$python_cmd" -m pytest --version >/dev/null 2>&1; then
  "$python_cmd" -m pytest backend
else
  echo "skip: backend test dependencies are not installed"
fi

if rg -n "SUPABASE_SERVICE_ROLE_KEY" backend >/dev/null 2>&1; then
  echo "forbidden: backend references SUPABASE_SERVICE_ROLE_KEY"
  exit 1
fi

echo "backend validation complete"
