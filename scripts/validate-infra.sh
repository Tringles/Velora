#!/usr/bin/env bash
set -euo pipefail

if [ ! -f infra/docker-compose.local.yml ]; then
  echo "missing: infra/docker-compose.local.yml"
  exit 1
fi

for service in frontend backend redis celery-worker celery-beat; do
  if ! rg -n "^  ${service}:" infra/docker-compose.local.yml >/dev/null; then
    echo "missing docker service: $service"
    exit 1
  fi
done

if command -v docker >/dev/null 2>&1; then
  docker compose -f infra/docker-compose.local.yml config >/dev/null
else
  echo "skip: docker is not installed"
fi

echo "infra validation complete"
