#!/usr/bin/env bash
set -euo pipefail

if [ ! -f backend/app/integrations/celery/beat_schedule.py ]; then
  echo "missing: backend/app/integrations/celery/beat_schedule.py"
  exit 1
fi

if [ ! -f specs/features/system/bootstrap/schedule-contract.yaml ]; then
  echo "missing: specs/features/system/bootstrap/schedule-contract.yaml"
  exit 1
fi

echo "scheduler validation complete"
