#!/usr/bin/env bash
set -euo pipefail

if [ ! -f frontend/package.json ]; then
  echo "missing: frontend/package.json"
  exit 1
fi

if rg -n "supabase|redis|celery|CELERY|REDIS_URL|DATABASE_URL" frontend --glob '!package.json' >/dev/null 2>&1; then
  echo "forbidden: frontend references backend-only services or secrets"
  exit 1
fi

if [ -d frontend/node_modules ]; then
  npm --prefix frontend run lint
  npm --prefix frontend run typecheck
else
  echo "skip: frontend/node_modules is not installed"
fi

echo "frontend validation complete"
