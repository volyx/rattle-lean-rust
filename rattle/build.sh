#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
for crate in weak lazy strong midpoint rejected bank; do
  echo "=== $crate ==="
  "./$crate/build.sh"
done
