#!/usr/bin/env bash
set -euo pipefail

if [ ! -f backend/app/integrations/celery/app.py ]; then
  echo "missing: backend/app/integrations/celery/app.py"
  exit 1
fi

if [ ! -f specs/features/system/bootstrap/async-contract.yaml ]; then
  echo "missing: specs/features/system/bootstrap/async-contract.yaml"
  exit 1
fi

echo "async validation complete"
