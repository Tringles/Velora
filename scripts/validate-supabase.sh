#!/usr/bin/env bash
set -euo pipefail

for path in supabase/config.toml supabase/schemas supabase/migrations supabase/seed.sql; do
  if [ ! -e "$path" ]; then
    echo "missing: $path"
    exit 1
  fi
done

if rg -n "SUPABASE_SERVICE_ROLE_KEY" supabase >/dev/null 2>&1; then
  echo "forbidden: supabase files reference SUPABASE_SERVICE_ROLE_KEY"
  exit 1
fi

echo "supabase validation complete"
