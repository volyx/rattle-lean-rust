#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../../expect-failure.sh
expect_failure "returns-clause-debited" ../../../prove.sh rejected/lazy_strong
