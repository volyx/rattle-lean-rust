#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
for group in java rust-lean antt rattle; do
  echo "=== $group ==="
  "./$group/build.sh"
done
