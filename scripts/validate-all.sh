#!/usr/bin/env bash
set -euo pipefail

bash scripts/check-workspace.sh
bash scripts/validate-contract.sh
bash scripts/validate-frontend.sh
bash scripts/validate-backend.sh
bash scripts/validate-async.sh
bash scripts/validate-scheduler.sh
bash scripts/validate-supabase.sh
bash scripts/validate-infra.sh
