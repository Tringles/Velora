#!/usr/bin/env bash
set -euo pipefail

missing=0

for path in frontend backend supabase infra specs scripts packages; do
  if [ ! -e "$path" ]; then
    echo "missing: $path"
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then
  exit 1
fi

echo "workspace structure looks ready"
