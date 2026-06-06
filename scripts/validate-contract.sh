#!/usr/bin/env bash
set -euo pipefail

if [ ! -d specs/features ]; then
  echo "missing: specs/features"
  exit 1
fi

missing=0
while IFS= read -r spec_dir; do
  for file in requirements.md contract.yaml db-contract.sql ui-contract.md tasks.md acceptance.md test-plan.md; do
    if [ ! -f "$spec_dir/$file" ]; then
      echo "missing: $spec_dir/$file"
      missing=1
    fi
  done
done < <(find specs/features -mindepth 2 -maxdepth 2 -type d)

if [ "$missing" -ne 0 ]; then
  exit 1
fi

echo "contract validation complete"
