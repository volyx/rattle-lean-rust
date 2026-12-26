#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source ../expect-failure.sh
antt=../.tools/antt/antt
"$antt" check src/Accepted.antt
for file in src/Rejected*.antt; do
  expect_failure "the goal fails, at" "$antt" check "$file"
done
